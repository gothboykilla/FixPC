# ДЗ 6. Импорт устройств и отчёт FixPC

На отдельной копии базы после schema.sql и seed.sql я запустил из каталога работы команду `psql -d fixpc -f practice.sql`. Скрипт рассчитан на один запуск.

## Загрузка

В devices.csv четыре поля в порядке customer_id, device_type, model, serial_number. Кодировка UTF-8, разделитель — запятая, первая строка содержит названия полей. Клиенты 1, 2 и 3 есть в базе. До загрузки было 24 устройства, после неё 27. Добавлено три строки, заголовок не учитывается.

## Отдельная проверка

После импорта до увеличения набора повторил команду \copy для отдельного файла bad.csv с тем же заголовком и одной строкой.

```
999999,laptop,Test,HW6-004
ERROR:  insert or update on table "devices" violates foreign key constraint "devices_customer_id_fkey"
DETAIL:  Key (customer_id)=(999999) is not present in table "customers".
```

Клиента 999999 нет, поэтому внешний ключ не позволил сохранить устройство. До и после ошибки в таблице было 27 строк.

## Выгрузка

Первый отчёт из ДЗ 4 показывает администраторов, принявших хотя бы три заказа в ноябре 2026 года. В запросе и report.csv совпадают порядок полей (month, administrator, accepted_orders), число строк (3) и значения. Первая строка в обоих случаях — 2026-11-01 | Андрей Иванов | 7.

## Поиск по модели

На копии добавил 50 000 устройств через generate_series и обновил статистику. Данные и условие поиска между замерами не менялись.

До создания индекса

```
Seq Scan on devices  (cost=0.00..1042.34 rows=1 width=15) (actual time=0.018..4.038 rows=1 loops=1)
  Filter: ((model)::text = 'Asus VivoBook'::text)
  Rows Removed by Filter: 50026
Planning Time: 2.090 ms
Execution Time: 4.065 ms
```

После создания индекса

```
Index Scan using idx_devices_model on devices  (cost=0.29..8.31 rows=1 width=15) (actual time=0.034..0.034 rows=1 loops=1)
  Index Cond: ((model)::text = 'Asus VivoBook'::text)
Planning Time: 1.977 ms
Execution Time: 0.065 ms
```

Сначала PostgreSQL просматривал всю таблицу. После создания idx_devices_model он нашёл нужную строку по индексу. Условие равенства отбирает одну модель среди 50027 записей, поэтому читать все строки невыгодно.
