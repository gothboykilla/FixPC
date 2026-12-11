BEGIN;
CREATE TABLE customers (
    customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name varchar(150) NOT NULL CHECK (trim(full_name) <> ''),
    phone varchar(20) NOT NULL UNIQUE CHECK (trim(phone) <> ''),
    email varchar(150)
);
CREATE TABLE employees (
    employee_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name varchar(150) NOT NULL CHECK (trim(full_name) <> ''),
    role varchar(20) NOT NULL CHECK (role IN ('admin', 'technician')),
    phone varchar(20) NOT NULL UNIQUE CHECK (trim(phone) <> '')
);
CREATE TABLE devices (
    device_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    device_type varchar(30) NOT NULL CHECK (device_type IN ('laptop', 'desktop')),
    model varchar(100) NOT NULL CHECK (trim(model) <> ''),
    serial_number varchar(100) UNIQUE
);
CREATE TABLE repair_orders (
    order_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    device_id integer NOT NULL REFERENCES devices(device_id) ON DELETE RESTRICT,
    admin_id integer NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    technician_id integer REFERENCES employees(employee_id) ON DELETE RESTRICT,
    problem text NOT NULL CHECK (trim(problem) <> ''),
    status varchar(20) NOT NULL DEFAULT 'accepted' CHECK (status IN ('accepted', 'in_progress', 'ready', 'issued', 'cancelled')),
    accepted_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_date date NOT NULL CHECK (due_date >= accepted_at::date),
    completed_at timestamp CHECK (completed_at >= accepted_at),
    issued_at timestamp CHECK (issued_at >= completed_at),
    cancelled_at timestamp CHECK (cancelled_at >= accepted_at),
    CHECK (status NOT IN ('in_progress', 'ready', 'issued') OR technician_id IS NOT NULL),
    CHECK ((status IN ('ready', 'issued')) = (completed_at IS NOT NULL)),
    CHECK ((status = 'issued') = (issued_at IS NOT NULL)),
    CHECK ((status = 'cancelled') = (cancelled_at IS NOT NULL))
);
CREATE UNIQUE INDEX one_open_order_per_device ON repair_orders(device_id)
WHERE status IN ('accepted', 'in_progress', 'ready');
CREATE TABLE services (
    service_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name varchar(150) NOT NULL UNIQUE CHECK (trim(name) <> ''),
    price numeric(10,2) NOT NULL CHECK (price >= 0),
    description text
);
CREATE TABLE order_services (
    order_id integer NOT NULL REFERENCES repair_orders(order_id) ON DELETE RESTRICT,
    service_id integer NOT NULL REFERENCES services(service_id) ON DELETE RESTRICT,
    quantity integer NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, service_id)
);
CREATE TABLE parts (
    part_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku varchar(40) NOT NULL UNIQUE CHECK (trim(sku) <> ''),
    name varchar(150) NOT NULL CHECK (trim(name) <> ''),
    price numeric(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0)
);
CREATE TABLE order_parts (
    order_id integer NOT NULL REFERENCES repair_orders(order_id) ON DELETE RESTRICT,
    part_id integer NOT NULL REFERENCES parts(part_id) ON DELETE RESTRICT,
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, part_id)
);
COMMIT;
