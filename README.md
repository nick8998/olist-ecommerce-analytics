# Аналитика маркетплейса Olist (E-Commerce Analytics)

Комплексное продуктовое и бизнес-исследование маркетплейса **Olist** на основе открытого датасета *Brazilian E-Commerce Public Dataset by Olist* (~100 000 заказов, 9 связанных таблиц).

**Стек:** `Python` (`pandas`, `numpy`, `scipy`, `matplotlib`, `seaborn`, `plotly`), `SQL` (`PostgreSQL`), `Jupyter Notebook`, `Git`.

---

## Статус проекта

- [x] **Модуль 1:** Инфраструктура, схема данных, Data Quality аудит и загрузка в PostgreSQL → [отчёт и принятые решения](docs/dq_decisions.md)
- [ ] **Модуль 2:** Аналитическая витрина `mart_orders`, бизнес-метрики (SQL + сверка в `pandas`)
- [ ] **Модуль 3:** Клиентская аналитика — когорты, Retention, RFM-сегментация и LTV
- [ ] **Модуль 4:** Логистика, клиентский опыт и статистическая проверка гипотез
- [ ] **Модуль 5:** Итоговые выводы (Executive Summary), визуализации и финальная упаковка

---

## Исходные таблицы датасета

| Файл | Назначение | Строк |
| :--- | :--- | ---: |
| `olist_orders_dataset.csv` | Заказы, статусы и временные метки жизненного цикла | 99 441 |
| `olist_order_items_dataset.csv` | Товарные позиции в заказах, цены, стоимость доставки, продавцы | 112 650 |
| `olist_order_payments_dataset.csv` | Способы оплаты, рассрочка, суммы платежей | 103 886 |
| `olist_order_reviews_dataset.csv` | Оценки (1–5) и отзывы клиентов | 99 224 |
| `olist_customers_dataset.csv` | Идентификаторы клиентов (`customer_id` / `customer_unique_id`) и география | 99 441 |
| `olist_products_dataset.csv` | Категории, вес и габариты товаров | 32 951 |
| `olist_sellers_dataset.csv` | Продавцы и их география | 3 095 |
| `olist_geolocation_dataset.csv` | Почтовые индексы и координаты | 1 000 163 |
| `product_category_name_translation.csv` | Перевод категорий с португальского на английский | 71 |

---

## Структура репозитория

```text
olist-ecommerce-analytics/
├── docs/
│   └── dq_decisions.md      # Аудит качества данных, ER-схема и правила обработки
├── notebooks/
│   └── 01_dq_audit.ipynb    # Разведочный аудит таблиц, пропусков, дублей и дат
├── scripts/
│   └── fast_analyze.py      # Быстрый первичный аудит сырых CSV
├── sql/
│   ├── 00_create_tables.sql # DDL-схема PostgreSQL с PK/FK
│   └── 01_load_checks.sql   # Сверка COUNT(*) и ссылочной целостности после загрузки
├── reports/
│   └── figures/             # Графики для финального отчёта
└── README.md
```
