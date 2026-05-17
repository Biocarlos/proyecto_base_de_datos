# README - Sistema de Gestión de Alquiler de Películas

## Descripción General

Este proyecto implementa una base de datos relacional para la gestión integral de una tienda de alquiler de películas.

Permite administrar:

- Clientes
- Películas
- Inventario
- Actores
- Categorías
- Tiendas
- Personal
- Alquileres
- Pagos
- Ubicación geográfica (direcciones, ciudades, países)

El modelo está diseñado para soportar operaciones comerciales completas, incluyendo control de inventario, historial de alquileres y procesamiento de pagos.

---

## Estructura Principal de la Base de Datos

### 1. Gestión de Clientes
**Tabla:** `customer`

Contiene información sobre clientes:

- `customer_id`
- `first_name`
- `last_name`
- `email`
- `address_id`
- `store_id`
- `active`
- `create_date`

**Relaciones:**

- Un cliente pertenece a una tienda
- Un cliente tiene una dirección
- Un cliente puede realizar múltiples alquileres
- Un cliente puede realizar múltiples pagos

---

### 2. Gestión de Películas
**Tabla:** `film`

Incluye:

- `title`
- `description`
- `release_year`
- `language_id`
- `rental_duration`
- `rental_rate`
- `length`
- `replacement_cost`
- `rating`
- `special_features`

**Relaciones:**

- Una película puede tener múltiples actores (`film_actor`)
- Una película puede pertenecer a múltiples categorías (`film_category`)
- Una película puede existir en múltiples inventarios

---

### 3. Inventario
**Tabla:** `inventory`

Representa copias físicas disponibles en tienda.

Campos:

- `inventory_id`
- `film_id`
- `store_id`

---

### 4. Alquileres
**Tabla:** `rental`

Registra transacciones de alquiler:

- `rental_date`
- `inventory_id`
- `customer_id`
- `return_date`
- `staff_id`

---

### 5. Pagos
**Tabla:** `payment`

Control financiero:

- `payment_id`
- `customer_id`
- `staff_id`
- `rental_id`
- `amount`
- `payment_date`

---

### 6. Personal y Tiendas
**Tablas:**

- `staff`
- `store`

Permiten gestionar:

- Empleados
- Gerentes
- Sucursales

---

### 7. Localización
**Jerarquía:**

`country` → `city` → `address`

---

### 8. Clasificación
**Tablas:**

- `category`
- `film_category`

---

### 9. Actores
**Tablas:**

- `actor`
- `film_actor`

---

## Relaciones Clave

- `customer.address_id → address.address_id`
- `customer.store_id → store.store_id`
- `inventory.film_id → film.film_id`
- `inventory.store_id → store.store_id`
- `rental.inventory_id → inventory.inventory_id`
- `rental.customer_id → customer.customer_id`
- `payment.rental_id → rental.rental_id`
- `film.language_id → language.language_id`
- `film_actor.actor_id → actor.actor_id`
- `film_category.category_id → category.category_id`

---

## Casos de Uso SQL

### Consultar historial de alquileres de un cliente:

```sql
SELECT c.first_name, c.last_name, f.title, r.rental_date, r.return_date
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id;
```

### Consultar ingresos por tienda:

```sql
SELECT s.store_id, SUM(p.amount) AS total_income
FROM payment p
JOIN staff st ON p.staff_id = st.staff_id
JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id;
```

### Top categorías más alquiladas:

```sql
SELECT cat.name, COUNT(*) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film_category fc ON i.film_id = fc.film_id
JOIN category cat ON fc.category_id = cat.category_id
GROUP BY cat.name
ORDER BY total_rentals DESC;
```

---

## Requisitos Técnicos

- MySQL / PostgreSQL / MariaDB
- SQL estándar
- Soporte para claves primarias y foráneas
- Herramienta de modelado ERD recomendada:
  - DBeaver
  - MySQL Workbench
  - pgAdmin

---

## Buenas Prácticas Implementadas

- Normalización relacional
- Integridad referencial
- Tablas puente para relaciones N:M
- Auditoría mediante `last_update`
- Separación modular por dominio

---

## Posibles Mejoras

- Índices avanzados para consultas complejas
- Procedimientos almacenados
- Vistas analíticas
- Triggers para auditoría avanzada
- Sistema de reservas online
- Dashboard BI

---

## Objetivo del Proyecto

Este esquema es ideal para:

- Práctica avanzada de SQL
- Análisis de datos
- Business Intelligence
- Diseño de bases de datos relacionales
- Optimización de consultas
- Desarrollo backend

---

## Autor

README generado para documentación profesional de proyecto SQL.

