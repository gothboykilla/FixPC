const parts = [
    {"id": 1, "sku": "P-001", "name": "SSD 500 ГБ", "price": 2800, "stock": 6},
    {"id": 2, "sku": "P-002", "name": "SSD 1 ТБ", "price": 4500, "stock": 7},
    {"id": 3, "sku": "P-003", "name": "DDR4 8 ГБ", "price": 1400, "stock": 8},
    {"id": 4, "sku": "P-004", "name": "DDR4 16 ГБ", "price": 2500, "stock": 9},
    {"id": 5, "sku": "P-005", "name": "Термопаста 4 г", "price": 450, "stock": 10},
    {"id": 6, "sku": "P-006", "name": "Вентилятор IdeaPad", "price": 850, "stock": 11},
    {"id": 7, "sku": "P-007", "name": "Вентилятор VivoBook", "price": 950, "stock": 12},
    {"id": 8, "sku": "P-008", "name": "Разъём питания DC", "price": 400, "stock": 5},
    {"id": 9, "sku": "P-009", "name": "Клавиатура Lenovo", "price": 1600, "stock": 6},
    {"id": 10, "sku": "P-010", "name": "Клавиатура ASUS", "price": 1700, "stock": 7},
    {"id": 11, "sku": "P-011", "name": "Матрица 15.6 FHD", "price": 5400, "stock": 8},
    {"id": 12, "sku": "P-012", "name": "Аккумулятор HP", "price": 3200, "stock": 9},
    {"id": 13, "sku": "P-013", "name": "Аккумулятор Dell", "price": 3500, "stock": 10},
    {"id": 14, "sku": "P-014", "name": "Блок питания 500 Вт", "price": 3000, "stock": 11},
    {"id": 15, "sku": "P-015", "name": "Блок питания 650 Вт", "price": 4200, "stock": 12},
    {"id": 16, "sku": "P-016", "name": "Wi-Fi AX200", "price": 1600, "stock": 5},
    {"id": 17, "sku": "P-017", "name": "Шлейф матрицы", "price": 700, "stock": 6},
    {"id": 18, "sku": "P-018", "name": "Корпус ноутбука", "price": 2900, "stock": 7},
    {"id": 19, "sku": "P-019", "name": "Кабель SATA", "price": 250, "stock": 8},
    {"id": 20, "sku": "P-020", "name": "Кулер процессора", "price": 1300, "stock": 9}
]
const orders = [
    {"id": 24, "device": "Lenovo IdeaPad 3", "customer": "Алексей Смирнов", "problem": "Повторная диагностика, не загружается", "date": "01.12.2026 09:00", "status": "Принята"},
    {"id": 23, "device": "Lenovo ThinkCentre M70", "customer": "Вадим Серов", "problem": "Не видит диск", "date": "01.12.2026 09:00", "status": "Принята"},
    {"id": 22, "device": "MSI MAG Infinite", "customer": "Вера Котова", "problem": "Выключается в игре", "date": "22.11.2026 09:00", "status": "Готова"},
    {"id": 21, "device": "ASUS ExpertCenter D5", "customer": "Сергей Громов", "problem": "Не включается после отключения питания", "date": "21.11.2026 09:00", "status": "Принята"},
    {"id": 20, "device": "HP ProDesk 400", "customer": "Полина Белова", "problem": "Сильно греется", "date": "20.11.2026 09:00", "status": "В работе"},
    {"id": 19, "device": "Dell OptiPlex 7090", "customer": "Илья Захаров", "problem": "Повреждён корпус", "date": "19.11.2026 09:00", "status": "Отменена"},
    {"id": 18, "device": "Lenovo ThinkBook 15", "customer": "Юлия Макарова", "problem": "Реклама в браузере", "date": "18.11.2026 09:00", "status": "Принята"},
    {"id": 17, "device": "Acer Swift 3", "customer": "Роман Андреев", "problem": "Не работает звук", "date": "17.11.2026 09:00", "status": "В работе"},
    {"id": 16, "device": "MSI Modern 14", "customer": "Алина Николаева", "problem": "Не подключается к Wi-Fi", "date": "16.11.2026 09:00", "status": "Готова"},
    {"id": 15, "device": "HP EliteBook 840", "customer": "Кирилл Степанов", "problem": "Синий экран", "date": "15.11.2026 09:00", "status": "Выдана"}
]
const orderParts = [
    {orderId: 20, partId: 5, quantity: 1, price: 450},
    {orderId: 20, partId: 20, quantity: 1, price: 1300}
]

const get = id => document.getElementById(id)
const part = get("part")
const order = get("order")
const qty = get("qty")
const search = get("search")

for (const p of parts) {
    part.add(new Option(p.sku + " · " + p.name, p.id))
}

part.value = 5
const filter = get("filter")

function showCards() {
    const cards = get("cards")
    cards.innerHTML = ""
    for (const o of orders) {
        const text = o.id + " " + o.device + " " + o.customer
        if (!text.toLowerCase().includes(filter.value.trim().toLowerCase())) continue
        const card = document.createElement("article")
        const active = Number(order.value) === o.id && o.status === "В работе"
        if (active) card.className = "active"
        card.innerHTML = '<b>№ ' + o.id + ' · ' + o.device + '</b><p>' + o.customer +
            ' · ' + o.problem + '</p><small>' + o.date + ' · ' + o.status + '</small>'
        if (active) card.innerHTML += ' · Выбрана'
        else if (o.status === "В работе") {
            const button = document.createElement("button")
            button.textContent = "Выбрать заявку"
            button.onclick = function() {
                order.value = o.id
                clearMessages()
                showOrder()
                part.focus()
            }
            card.append(" ", button)
        }
        cards.append(card)
    }
    get("missing").hidden = cards.childElementCount > 0
}

filter.oninput = showCards
get("clear").onclick = function() {
    filter.value = ""
    showCards()
}

function showStock() {
    const query = search.value.trim().toLowerCase()
    const rows = get("rows")
    rows.innerHTML = ""
    for (const p of parts) {
        if (!(p.sku + " " + p.name).toLowerCase().includes(query)) continue
        const row = rows.insertRow()
        if (p.id === Number(part.value)) row.className = "active"
        row.innerHTML = '<td>' + p.name + '<small>' + p.sku + '</small></td>' +
            '<td>' + p.price + '</td><td>' + p.stock + '</td><td><button>Выбрать</button></td>'
        if (row.className) row.querySelector("button").textContent = "Выбрана"
        row.querySelector("button").onclick = function() {
            part.value = p.id
            clearMessages()
            showStock()
            qty.focus()
            qty.select()
        }
    }
    get("count").textContent = "Показано " + rows.rows.length + " из " + parts.length
    get("empty").hidden = rows.rows.length > 0
}

function showOrder() {
    showCards()
    const current = orders.find(o => o.id === Number(order.value))
    const box = get("items")
    box.innerHTML = ""
    if (!current || current.status !== "В работе") return
    box.innerHTML = '<b>№ ' + current.id + ' · ' + current.device + '</b><br><small>' + current.problem + '</small>'
    let total = 0
    for (const item of orderParts) {
        if (item.orderId !== current.id) continue
        const p = parts.find(p => p.id === item.partId)
        const sum = item.quantity * item.price
        total += sum
        box.innerHTML += '<p>' + p.name + ' · ' + item.quantity + ' × ' + item.price + ' = ' + sum + ' ₽</p>'
    }
    box.innerHTML += '<p><b>Всего за запчасти: ' + total + ' ₽</b></p>'
}

function clearMessages() {
    get("result").textContent = ""
    for (const field of [order, part, qty]) {
        get(field.id + "Error").textContent = ""
        field.removeAttribute("aria-invalid")
    }
}

function error(field, message) {
    get(field.id + "Error").textContent = message
    field.setAttribute("aria-invalid", "true")
    field.focus()
}

get("issue").onsubmit = function(event) {
    event.preventDefault()
    clearMessages()
    const current = orders.find(o => o.id === Number(order.value))
    const selected = parts.find(p => p.id === Number(part.value))
    const amount = Number(qty.value)
    if (!current) return error(order, "Заявка не найдена среди заявок в работе. Введите 17 или 20.")
    if (current.status !== "В работе") return error(order, "Статус: " + current.status + ". Выберите заявку в работе.")
    if (!selected) return error(part, "Выберите запчасть из списка.")
    if (!Number.isInteger(amount) || amount < 1) return error(qty, "Введите целое число от 1.")
    if (amount > selected.stock) {
        return error(qty, selected.stock === 0 ? "Нет на складе. Выберите другую запчасть." :
            "Не хватает запчастей. Укажите не больше " + selected.stock + " шт.")
    }

    const item = orderParts.find(i => i.orderId === current.id && i.partId === selected.id)
    if (item) {
        item.quantity += amount
    } else {
        orderParts.push({orderId: current.id, partId: selected.id, quantity: amount, price: selected.price})
    }
    selected.stock -= amount
    showStock()
    showOrder()
    get("result").textContent = "Заявка № " + current.id + ". Списано: " + selected.name +
        " — " + amount + " шт. Остаток: " + selected.stock + " шт."
}

search.oninput = showStock
get("reset").onclick = function() {
    search.value = ""
    showStock()
}
get("issue").oninput = clearMessages
order.oninput = showOrder
part.onchange = showStock
showStock()
showOrder()
