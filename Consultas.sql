-- 1. Muestra los nombres de todas las películas con una clasificación por edades de ‘Rʼ.
-- Dificultad: Básica. Uso de una cláusula SELECT simple con un filtro WHERE.
SELECT title FROM film WHERE rating = 'R';

-- 2. Encuentra los nombres de los actores que tengan un “actor_idˮ entre 30 y 40.
-- Dificultad: Básica. Uso de SELECT con WHERE utilizando el operador BETWEEN.
SELECT first_name, last_name FROM actor WHERE actor_id BETWEEN 30 AND 40;

-- 3. Obtén las películas cuyo idioma coincide con el idioma original.
-- Dificultad: Básica. Filtro WHERE comparando dos columnas de la misma tabla.
SELECT title FROM film WHERE language_id = original_language_id;

-- 4. Ordena las películas por duración de forma ascendente.
-- Dificultad: Básica. Uso de ORDER BY para ordenar resultados.
SELECT title, length FROM film ORDER BY length ASC;

-- 5. Encuentra el nombre y apellido de los actores que tengan ‘Allenʼ en su apellido.
-- Dificultad: Básica. Búsqueda de patrones de texto usando LIKE y comodines (%).
SELECT first_name, last_name FROM actor WHERE last_name LIKE '%Allen%';

-- 6. Encuentra la cantidad total de películas en cada clasificación de la tabla “filmˮ y muestra la clasificación junto con el recuento.
-- Dificultad: Media. Uso de funciones de agregación (COUNT) combinadas con agrupación (GROUP BY).
SELECT rating, COUNT(*) AS total_films FROM film GROUP BY rating;

-- 7. Encuentra el título de todas las películas que son ‘PG13ʼ o tienen una duración mayor a 3 horas en la tabla film.
-- Dificultad: Básica. Filtros múltiples en el WHERE utilizando operadores lógicos (OR).
SELECT title FROM film WHERE rating = 'PG-13' OR length > 180;

-- 8. Encuentra la variabilidad de lo que costaría reemplazar las películas.
-- Dificultad: Media. Uso de funciones estadísticas de agregación avanzadas (VARIANCE, STDDEV).
SELECT VARIANCE(replacement_cost) AS cost_variance, STDDEV(replacement_cost) AS cost_stddev FROM film;

-- 9. Encuentra la mayor y menor duración de una película de nuestra BBDD.
-- Dificultad: Básica. Aplicación de funciones de agregación simples (MAX, MIN) sobre toda la tabla.
SELECT MAX(length) AS max_duration, MIN(length) AS min_duration FROM film;

-- 10. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.
-- (Antepenúltimo significa el tercero empezando por el final: 3rd from last)
-- Dificultad: Media. Uso conjunto de ORDER BY y paginación con LIMIT y OFFSET.
SELECT amount FROM payment ORDER BY payment_date DESC LIMIT 1 OFFSET 2;

-- 11. Encuentra el título de las películas en la tabla “filmˮ que no sean ni ‘NC17ʼ ni ‘Gʼ en cuanto a su clasificación.
-- Dificultad: Básica. Exclusión de un conjunto de valores usando NOT IN.
SELECT title FROM film WHERE rating NOT IN ('NC-17', 'G');

-- 12. Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración.
-- Dificultad: Media. Agrupación (GROUP BY) aplicada junto con la función de media (AVG).
SELECT rating, AVG(length) AS avg_duration FROM film GROUP BY rating;

-- 13. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.
-- Dificultad: Básica. Filtro numérico simple con WHERE.
SELECT title FROM film WHERE length > 180;

-- 14. ¿Cuánto dinero ha generado en total la empresa?
-- Dificultad: Básica. Aplicación de agregación global (SUM) sobre toda la tabla.
SELECT SUM(amount) AS total_revenue FROM payment;

-- 15. Muestra los 10 clientes con mayor valor de id.
-- Dificultad: Básica. Ordenación y limitación del número de registros con LIMIT.
SELECT * FROM customer ORDER BY customer_id DESC LIMIT 10;

-- 16. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igbyʼ.
-- Dificultad: Avanzada. Requiere cruzar 3 tablas (actor, film_actor, film) mediante INNER JOIN para relacionar identidades.
SELECT a.first_name, a.last_name 
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Egg Igby';

-- 17. Selecciona todos los nombres de las películas únicos.
-- Dificultad: Básica. Uso de DISTINCT para eliminar registros duplicados en el resultado.
SELECT DISTINCT title FROM film;

-- 18. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “filmˮ.
-- Dificultad: Avanzada. Implica múltiples JOINs (3 tablas) junto con filtros en tablas diferentes (nombre de categoría y duración).
SELECT f.title 
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Comedy' AND f.length > 180;

-- 19. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración.
-- Dificultad: Avanzada. Combina múltiples JOINs, GROUP BY y filtrado sobre grupos utilizando HAVING.
SELECT c.name, AVG(f.length) as avg_duration
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
GROUP BY c.name
HAVING AVG(f.length) > 110;

-- 20. ¿Cuál es la media de duración del alquiler de las películas?
-- Interpretación 1: La duración permitida establecida en film
-- Dificultad: Básica. Media global de una columna.
SELECT AVG(rental_duration) FROM film;
-- Interpretación 2: El tiempo real que los usuarios tardaron en devolverlas
-- SELECT AVG(TIMESTAMPDIFF(HOUR, rental_date, return_date)) FROM rental WHERE return_date IS NOT NULL;

-- 21. Crea una columna con el nombre y apellidos de todos los actores y actrices.
-- Dificultad: Básica. Manipulación de strings utilizando la función CONCAT.
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM actor;

-- 22. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.
-- Dificultad: Media. Extracción de fecha a partir de un timestamp usando DATE() para agrupar (GROUP BY) y ordenar.
SELECT DATE(rental_date) as rental_day, COUNT(*) as num_rentals
FROM rental
GROUP BY DATE(rental_date)
ORDER BY num_rentals DESC;

-- 23. Encuentra las películas con una duración superior al promedio.
-- Dificultad: Media. Uso de una subconsulta simple en la cláusula WHERE.
SELECT title FROM film WHERE length > (SELECT AVG(length) FROM film);

-- 24. Averigua el número de alquileres registrados por mes.
-- Dificultad: Media. Uso de funciones de formato de fecha (DATE_FORMAT) para agrupaciones temporales.
SELECT DATE_FORMAT(rental_date, '%Y-%m') as rental_month, COUNT(*) as num_rentals
FROM rental
GROUP BY rental_month;

-- 25. Encuentra el promedio, la desviación estándar y varianza del total pagado.
-- Dificultad: Media. Múltiples funciones estadísticas en la misma consulta.
SELECT AVG(amount), STDDEV(amount), VARIANCE(amount) FROM payment;

-- 26. ¿Qué películas se alquilan por encima del precio medio?
-- Dificultad: Media. Filtrado comparando con un valor calculado en una subconsulta escalar.
SELECT title FROM film WHERE rental_rate > (SELECT AVG(rental_rate) FROM film);

-- 27. Muestra el id de los actores que hayan participado en más de 40 películas.
-- Dificultad: Media. Uso de HAVING para filtrar registros agregados después de hacer un GROUP BY.
SELECT actor_id 
FROM film_actor 
GROUP BY actor_id 
HAVING COUNT(film_id) > 40;

-- 28. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.
-- Dificultad: Media. Empleo de LEFT JOIN para no descartar películas que no tengan registros en el inventario.
SELECT f.title, COUNT(i.inventory_id) as amount_in_inventory
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
GROUP BY f.title;

-- 29. Obtener los actores y el número de películas en las que ha actuado.
-- Dificultad: Media. Relación de 2 tablas (JOIN) junto con agrupamiento.
SELECT a.first_name, a.last_name, COUNT(fa.film_id) as film_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name;

-- 30. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.
-- Dificultad: Avanzada. Encadenamiento de LEFT JOINs garantizando que la tabla inicial (film) mantenga todos sus registros.
SELECT f.title, a.first_name, a.last_name
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
LEFT JOIN actor a ON fa.actor_id = a.actor_id;

-- 31. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.
-- Dificultad: Avanzada. Similar a la anterior, encadenando LEFT JOINs desde la perspectiva de actor.
SELECT a.first_name, a.last_name, f.title
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
LEFT JOIN film f ON fa.film_id = f.film_id;

-- 32. Obtener todas las películas que tenemos y todos los registros de alquiler.
-- Esta consulta puede generar muchos resultados, se asume un JOIN para ver historial.
-- Dificultad: Media. Uso de INNER JOIN cruzando 3 tablas secuenciales.
SELECT f.title, r.rental_date, r.return_date
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id;

-- 33. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.
-- Dificultad: Avanzada. Une tablas, calcula sumas agrupadas, ordena por el agregado y restringe el límite (LIMIT).
SELECT c.first_name, c.last_name, SUM(p.amount) as total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;

-- 34. Selecciona todos los actores cuyo primer nombre es 'Johnny'.
-- Dificultad: Básica. Filtro simple exacto en el WHERE.
SELECT * FROM actor WHERE first_name = 'Johnny';

-- 35. Renombra la columna “first_nameˮ como Nombre y “last_nameˮ como Apellido.
-- Dificultad: Básica. Empleo de alias (AS) para las columnas del SELECT.
SELECT first_name AS Nombre, last_name AS Apellido FROM actor;

-- 36. Encuentra el ID del actor más bajo y más alto en la tabla actor.
-- Dificultad: Básica. Uso de las funciones escalares MIN y MAX.
SELECT MIN(actor_id), MAX(actor_id) FROM actor;

-- 37. Cuenta cuántos actores hay en la tabla “actorˮ.
-- Dificultad: Básica. Conteo total de filas usando COUNT(*).
SELECT COUNT(*) FROM actor;

-- 38. Selecciona todos los actores y ordénalos por apellido en orden ascendente.
-- Dificultad: Básica. Uso de ORDER BY.
SELECT * FROM actor ORDER BY last_name ASC;

-- 39. Selecciona las primeras 5 películas de la tabla “filmˮ.
-- Dificultad: Básica. Uso simple de LIMIT.
SELECT * FROM film LIMIT 5;

-- 40. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?
-- Dificultad: Media. Combina GROUP BY, COUNT, ORDER BY y LIMIT para encontrar la moda (el valor más frecuente).
SELECT first_name, COUNT(*) as count
FROM actor 
GROUP BY first_name 
ORDER BY count DESC 
LIMIT 1;

-- 41. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.
-- Dificultad: Básica. JOIN clásico entre 2 tablas (relación clave foránea - clave primaria).
SELECT r.rental_id, c.first_name, c.last_name
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id;

-- 42. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.
-- Dificultad: Media. Empleo de LEFT JOIN en un escenario práctico de negocio.
SELECT c.first_name, c.last_name, r.rental_id
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id;

-- 43. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué?
-- Dificultad: Básica/Media. Conceptualmente sencillo, pero demuestra el problema de realizar productos cartesianos.
SELECT * FROM film CROSS JOIN category;
-- Respuesta: Un CROSS JOIN devuelve el producto cartesiano (todas las combinaciones posibles). 
-- En este caso, asocia cada película con todas las categorías existentes, lo cual generalmente NO aporta valor de negocio 
-- porque una película pertenece a categorías específicas, no a todas. Genera datos redundantes y a menudo incorrectos semánticamente.

-- 44. Encuentra los actores que han participado en películas de la categoría 'Action'.
-- Dificultad: Avanzada. Intervienen 4 tablas mediante JOIN y se requiere usar DISTINCT para evitar actores duplicados.
SELECT DISTINCT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film_category fc ON fa.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';

-- 45. Encuentra todos los actores que no han participado en películas.
-- Dificultad: Avanzada. Uso de patrón "Anti-Join" combinando LEFT JOIN y buscando registros nulos (IS NULL) en la tabla unida.
SELECT a.first_name, a.last_name
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
WHERE fa.film_id IS NULL;

-- 46. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.
-- Dificultad: Media. Relación de tablas (JOIN) y recuento sobre grupo.
SELECT a.first_name, a.last_name, COUNT(fa.film_id) as movie_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name;

-- 47. Crea una vista llamada “actor_num_peliculasˮ que muestre los nombres de los actores y el número de películas en las que han participado.
-- Dificultad: Avanzada. Introducción de lenguajes DDL para definir objetos de base de datos persistentes (CREATE VIEW).
CREATE VIEW actor_num_peliculas AS
SELECT a.first_name, a.last_name, COUNT(fa.film_id) as movie_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name;

-- 48. Calcula el número total de alquileres realizados por cada cliente.
-- Dificultad: Media. Aplicación habitual de agregaciones por dimensión relacional.
SELECT c.first_name, c.last_name, COUNT(r.rental_id) as total_rentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- 49. Calcula la duración total de las películas en la categoría 'Action'.
-- Dificultad: Avanzada. Uso de JOIN a 3 tablas combinado con agregación (SUM) sin agrupar por dimensiones.
SELECT SUM(f.length) as total_duration_action
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';

-- 50. Crea una tabla temporal llamada “cliente_rentas_temporalˮ para almacenar el total de alquileres por cliente.
-- Dificultad: Avanzada. Creación de estructuras temporales en sesión (CREATE TEMPORARY TABLE) mediante el resultado de un SELECT.
CREATE TEMPORARY TABLE cliente_rentas_temporal AS
SELECT c.customer_id, COUNT(r.rental_id) as total_rentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id;

-- 51. Crea una tabla temporal llamada “peliculas_alquiladasˮ que almacene las películas que han sido alquiladas al menos 10 veces.
-- Dificultad: Avanzada. Creación de tabla temporal que incluye operaciones complejas con JOIN, GROUP BY y HAVING.
CREATE TEMPORARY TABLE peliculas_alquiladas AS
SELECT f.title, COUNT(r.rental_id) as times_rented
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
HAVING times_rented >= 10;

-- 52. Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sandersʼ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película.
-- Dificultad: Avanzada. Múltiples JOINs (4 tablas), filtros lógicos compuestos, evaluación de nulos (IS NULL) y ordenación.
SELECT f.title
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id
WHERE c.first_name = 'Tammy' AND c.last_name = 'Sanders'
AND r.return_date IS NULL
ORDER BY f.title;

-- 53. Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fiʼ. Ordena los resultados alfabéticamente por apellido.
-- Dificultad: Avanzada. Múltiples JOINs (4 tablas), deduplicación (DISTINCT) y ordenación.
SELECT DISTINCT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film_category fc ON fa.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Sci-Fi'
ORDER BY a.last_name;

-- 54. Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaperʼ se alquilara por primera vez.
-- Paso 1: Encontrar la fecha del primer alquiler de 'Spartacus Cheaper'
-- Paso 2: Filtrar películas alquiladas después de esa fecha y sus actores
-- Dificultad: Muy Avanzada. Subconsulta escalar con funciones de agregación y joins, que filtra la consulta principal que también tiene JOINs complejos.
SELECT DISTINCT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_date > (
    SELECT MIN(r2.rental_date)
    FROM film f2
    JOIN inventory i2 ON f2.film_id = i2.film_id
    JOIN rental r2 ON i2.inventory_id = r2.inventory_id
    WHERE f2.title = 'Spartacus Cheaper'
)
ORDER BY a.last_name;

-- 55. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Musicʼ.
-- Dificultad: Avanzada. Implementación de una exclusión usando una subconsulta con múltiples JOINs dentro del operador NOT IN.
SELECT first_name, last_name 
FROM actor 
WHERE actor_id NOT IN (
    SELECT DISTINCT a.actor_id
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    JOIN film_category fc ON fa.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    WHERE c.name = 'Music'
);

-- 56. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.
-- Asumiendo que se refiere al tiempo que el cliente tuvo la película (return_date - rental_date)
-- Dificultad: Media. Requiere utilizar funciones de fecha dinámicas (DATEDIFF) cruzando tablas vinculadas.
SELECT DISTINCT f.title
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
WHERE DATEDIFF(r.return_date, r.rental_date) > 8;

-- 57. Encuentra el título de todas las películas que son de la misma categoría que ‘Animationʼ.
-- Dificultad: Media. Encadenamiento de JOINs (3 tablas).
SELECT f.title
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Animation';

-- 58. Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Feverʼ. Ordena los resultados alfabéticamente por título de película.
-- Dificultad: Media. Uso de una subconsulta en el filtro WHERE.
SELECT title
FROM film
WHERE length = (SELECT length FROM film WHERE title = 'Dancing Fever')
ORDER BY title;

-- 59. Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido.
-- Dificultad: Avanzada. Combina agrupaciones y funciones de agregación avanzadas como COUNT(DISTINCT) en la cláusula HAVING.
SELECT c.first_name, c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.film_id) >= 7
ORDER BY c.last_name;

-- 60. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.
-- Dificultad: Avanzada. Cruce de múltiples tablas (4 tablas) y recuento a nivel agregado.
SELECT c.name, COUNT(r.rental_id) as rental_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN inventory i ON fc.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name;

-- 61. Encuentra el número de películas por categoría estrenadas en 2006.
-- Dificultad: Avanzada. Igual a la anterior pero añadiendo un filtro WHERE entre JOIN y GROUP BY.
SELECT c.name, COUNT(f.film_id) as films_in_2006
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
WHERE f.release_year = 2006
GROUP BY c.name;

-- 62. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.
-- Dificultad: Básica. Demostración práctica de un producto cartesiano con CROSS JOIN.
SELECT s.first_name, s.last_name, st.store_id
FROM staff s
CROSS JOIN store st;

-- 63. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad de películas alquiladas
-- Dificultad: Media. Agrupación por múltiples campos y uso de la función COUNT.
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) as total_rentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
