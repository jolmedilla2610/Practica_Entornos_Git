CREATE DATABASE Refugio_EX CHARACTER SET utf8mb4;

USE Refugio_EX;

CREATE TABLE cat_cuidadores (
  id_cuidador INT PRIMARY KEY,
  nombre VARCHAR(80) NOT NULL
);

INSERT INTO cat_cuidadores VALUES (1,'Ana');
INSERT INTO cat_cuidadores VALUES (2,'Pedro');
INSERT INTO cat_cuidadores VALUES (3,'Sofía');
INSERT INTO cat_cuidadores VALUES (4,'Luis');   -- без gatos
INSERT INTO cat_cuidadores VALUES (5,'Nina');   -- без gatos
INSERT INTO cat_cuidadores VALUES (6,'Tom');    -- без gatos

CREATE TABLE cat_gatos (
  id_gato INT PRIMARY KEY,
  id_cuidador INT NOT NULL,
  categoria VARCHAR(30) NOT NULL,      -- Cachorro / Adulto / Senior
  nombre VARCHAR(120) NOT NULL,        -- Nombre del gato
  fecha_ingreso VARCHAR(10) NOT NULL,  -- Fecha de llegada al refugio
  fecha_adopcion VARCHAR(10) NOT NULL, -- Fecha de adopción
  CONSTRAINT fk_cat_gato_cuidador
    FOREIGN KEY (id_cuidador)
    REFERENCES cat_cuidadores(id_cuidador)
);

INSERT INTO cat_gatos VALUES (7000,1,'Adulto','Milo','2026-03-01','2026-06-15');
INSERT INTO cat_gatos VALUES (7001,1,'Cachorro','Luna','2026-03-10','2026-07-01'); -- sin gastos
INSERT INTO cat_gatos VALUES (7002,2,'Adulto','Simba','2026-03-05','2026-06-20');
INSERT INTO cat_gatos VALUES (7003,3,'Senior','Tom','2026-03-07','2026-11-10');  -- sin gastos
INSERT INTO cat_gatos VALUES (7004,3,'Adulto','Nala','2026-03-07','2026-12-01'); -- sin gastos
INSERT INTO cat_gatos VALUES (7005,2,'Adulto','Leo','2026-03-05','2026-06-20');
INSERT INTO cat_gatos VALUES (7006,2,'Cachorro','Kira','2026-08-05','2026-09-10');
INSERT INTO cat_gatos VALUES (7007,2,'Cachorro','Olivia','2026-05-05','2026-07-20');

CREATE TABLE cat_gastos (
  id_gasto INT PRIMARY KEY,
  id_gato INT NOT NULL,
  concepto VARCHAR(80) NOT NULL,    -- Comida, Veterinario, Juguetes…
  importe INT NOT NULL,
  fecha_gasto VARCHAR(10) NOT NULL,
  CONSTRAINT fk_cat_gasto_gato
    FOREIGN KEY (id_gato)
    REFERENCES cat_gatos(id_gato)
);

INSERT INTO cat_gastos VALUES (8000,7000,'Comida',300,'2026-02-20');
INSERT INTO cat_gastos VALUES (8001,7000,'Veterinario',250,'2026-02-25');
INSERT INTO cat_gastos VALUES (8002,7002,'Vacunas',150,'2026-02-22');
INSERT INTO cat_gastos VALUES (8003,7000,'Veterinario',2050,'2026-02-25'); -- duplicado
INSERT INTO cat_gastos VALUES (8004,7000,'Veterinario',20,'2026-02-25'); -- duplicado
INSERT INTO cat_gastos VALUES (8005,7002,'Comida',1250,'2026-02-25');
INSERT INTO cat_gastos VALUES (8006,7006,'Arena',10,'2026-01-25');
INSERT INTO cat_gastos VALUES (8007,7006,'Comida',150,'2026-02-25');
INSERT INTO cat_gastos VALUES (8008,7006,'Veterinario',30,'2026-02-28');
INSERT INTO cat_gastos VALUES (8009,7007,'Juguetes',300,'2026-04-28');
INSERT INTO cat_gastos VALUES (8010,7007,'Cama',100,'2026-04-28');

CREATE TABLE dog_perros (
  id_perro INT PRIMARY KEY,
  id_cuidador INT NOT NULL,
  categoria VARCHAR(30) NOT NULL,      -- Cachorro / Adulto / Senior
  nombre VARCHAR(120) NOT NULL,        -- Nombre del perro
  fecha_ingreso VARCHAR(10) NOT NULL,  -- Fecha de llegada
  fecha_adopcion VARCHAR(10) NOT NULL, -- Fecha de adopción
  CONSTRAINT fk_dog_perro_cuidador
    FOREIGN KEY (id_cuidador)
    REFERENCES cat_cuidadores(id_cuidador)
);

INSERT INTO dog_perros VALUES (9000,1,'Adulto','Rocky','2026-03-01','2026-06-15');
INSERT INTO dog_perros VALUES (9001,1,'Cachorro','Bimba','2026-03-10','2026-07-01'); -- sin gastos
INSERT INTO dog_perros VALUES (9002,2,'Adulto','Thor','2026-06-05','2026-07-20');
INSERT INTO dog_perros VALUES (9003,3,'Senior','Bruno','2026-05-09','2026-11-10'); -- sin gastos
INSERT INTO dog_perros VALUES (9004,3,'Adulto','Lola','2026-03-07','2026-12-01');  -- sin gastos
INSERT INTO dog_perros VALUES (9005,2,'Adulto','Max','2026-03-05','2026-06-20');
INSERT INTO dog_perros VALUES (9006,2,'Cachorro','Kira','2026-08-05','2026-09-10');
INSERT INTO dog_perros VALUES (9007,2,'Cachorro','Nina','2026-05-05','2026-07-20');


CREATE TABLE dog_gastos (
  id_gasto INT PRIMARY KEY,
  id_perro INT NOT NULL,
  concepto VARCHAR(80) NOT NULL,    -- Comida, Veterinario, Correa…
  importe INT NOT NULL,
  fecha_gasto VARCHAR(10) NOT NULL,
  CONSTRAINT fk_dog_gasto_perro
    FOREIGN KEY (id_perro)
    REFERENCES dog_perros(id_perro)
);

INSERT INTO dog_gastos VALUES (9500,9000,'Comida',1300,'2026-02-20');
INSERT INTO dog_gastos VALUES (9501,9000,'Veterinario',20,'2026-02-25');
INSERT INTO dog_gastos VALUES (9502,9002,'Vacunas',300,'2026-02-22');
INSERT INTO dog_gastos VALUES (9503,9000,'Veterinario',850,'2026-02-25'); -- duplicado
INSERT INTO dog_gastos VALUES (9504,9000,'Veterinario',650,'2026-02-25'); -- duplicado
INSERT INTO dog_gastos VALUES (9505,9002,'Comida',1250,'2026-02-25');
INSERT INTO dog_gastos VALUES (9506,9006,'Champú',10,'2026-01-25');
INSERT INTO dog_gastos VALUES (9507,9006,'Comida',150,'2026-02-25');
INSERT INTO dog_gastos VALUES (9508,9006,'Veterinario',35,'2026-02-28');
INSERT INTO dog_gastos VALUES (9509,9007,'Juguete',380,'2026-04-28');
INSERT INTO dog_gastos VALUES (9510,9007,'Correa',200,'2026-04-28');

CREATE TABLE prov_proveedores (
  id_proveedor INT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL
);

INSERT INTO prov_proveedores VALUES
(1,'PetFood Iberia'),
(2,'AnimalSupplies SL'),
(3,'VetMarket Europa');

CREATE TABLE prov_alimentos (
  id_alimento INT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  especie_destino ENUM('GATO','PERRO','AMBOS') NOT NULL
);

INSERT INTO prov_alimentos VALUES
(10,'Pienso Premium', 'AMBOS'),
(11,'Latas Gastro',   'GATO'),
(12,'Pienso Cachorro','PERRO'),
(13,'Snacks Dentales','AMBOS');

CREATE TABLE prov_precios (
  id_proveedor INT NOT NULL,
  id_alimento INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  fecha_precio DATE NOT NULL,
  PRIMARY KEY (id_proveedor, id_alimento, fecha_precio),
  CONSTRAINT fk_precio_prov FOREIGN KEY (id_proveedor) REFERENCES prov_proveedores(id_proveedor),
  CONSTRAINT fk_precio_alim FOREIGN KEY (id_alimento) REFERENCES prov_alimentos(id_alimento)
);

INSERT INTO prov_precios VALUES
(1,10, 22.50,'2026-02-01'),
(2,10, 24.00,'2026-02-01'),
(3,10, 21.80,'2026-02-01'),
(1,11,  3.20,'2026-02-01'),
(2,11,  3.10,'2026-02-01'),
(1,12, 18.90,'2026-02-01'),
(2,12, 19.50,'2026-02-01'),
(3,12, 20.00,'2026-02-01'),
(3,13,  5.40,'2026-02-01');

CREATE TABLE prov_compras_gatos (
  id_compra INT PRIMARY KEY,
  id_gato INT NOT NULL,
  id_proveedor INT NOT NULL,
  id_alimento INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  fecha_compra DATE NOT NULL,
  CONSTRAINT fk_cg_gato FOREIGN KEY (id_gato) REFERENCES cat_gatos(id_gato),
  CONSTRAINT fk_cg_prov FOREIGN KEY (id_proveedor) REFERENCES prov_proveedores(id_proveedor),
  CONSTRAINT fk_cg_alim FOREIGN KEY (id_alimento) REFERENCES prov_alimentos(id_alimento)
);

CREATE TABLE prov_compras_perros (
  id_compra INT PRIMARY KEY,
  id_perro INT NOT NULL,
  id_proveedor INT NOT NULL,
  id_alimento INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  fecha_compra DATE NOT NULL,
  CONSTRAINT fk_cp_perro FOREIGN KEY (id_perro) REFERENCES dog_perros(id_perro),
  CONSTRAINT fk_cp_prov FOREIGN KEY (id_proveedor) REFERENCES prov_proveedores(id_proveedor),
  CONSTRAINT fk_cp_alim FOREIGN KEY (id_alimento) REFERENCES prov_alimentos(id_alimento)
);

INSERT INTO prov_compras_gatos VALUES
(1000,7000,1,10,2,22.50,'2026-02-03'),
(1001,7000,2,11,6, 3.10,'2026-02-05'),
(1002,7002,2,10,1,24.00,'2026-02-06');

INSERT INTO prov_compras_perros VALUES
(2000,9006,1,12,1,18.90,'2026-02-04'),
(2001,9000,3,10,2,21.80,'2026-02-07'),
(2002,9002,2,13,3, 5.40,'2026-02-08');
-- 

=================================================================

/*EJERCICIO 0*/
/*Apartado a*/

select cat_gatos.id_cuidador , cat_gatos.categoria, cat_gatos.nombre , cat_gastos.importe
from cat_gastos
inner join cat_gatos 
on cat_gastos.id_gato=cat_gatos.id_gato;

select
	cat_cuidadores.nombre,
	tablarefugio.categoria ,
	tablarefugio.nombre ,
	tablarefugio.concepto,
	sum(tablarefugio.importe)
from
	cat_cuidadores
left join (
	select
		cat_gatos.id_cuidador,
		cat_gatos.categoria,
		cat_gatos.nombre ,
		cat_gastos.concepto,
		cat_gastos.importe
	from
		cat_gastos
	inner join cat_gatos 
on
		cat_gastos.id_gato = cat_gatos.id_gato) tablarefugio
on
	cat_cuidadores.id_cuidador = tablarefugio.id_cuidador
	group by cat_cuidadores.nombre, tablarefugio.categoria, tablarefugio.nombre , tablarefugio.concepto
	;

/*Apartado b*/

select dog_perros.id_cuidador , dog_perros.categoria, dog_perros.nombre , dog_gastos.importe
from dog_gastos
inner join dog_perros 
on dog_gastos.id_perro=dog_perros.id_perro;

select
	cat_cuidadores.nombre,
	tablarefugio.categoria ,
	tablarefugio.nombre ,
	tablarefugio.concepto,
	sum(tablarefugio.importe)
from
	cat_cuidadores
left join (
	select
		dog_perros.id_cuidador,
		dog_perros.categoria,
		dog_perros.nombre ,
		dog_gastos.concepto,
		dog_gastos.importe
	from
		dog_gastos
	inner join dog_perros 
on
		dog_gastos.id_perro = dog_perros.id_perro) tablarefugio
on
	cat_cuidadores.id_cuidador = tablarefugio.id_cuidador
	group by cat_cuidadores.nombre, tablarefugio.categoria, tablarefugio.nombre , tablarefugio.concepto
	;


/*Apartado C*/

select
	cat_cuidadores.id_cuidador ,
	cat_cuidadores.nombre as cuidador ,
	'gato' as tipo_animal ,
	cat_gatos.id_gato as id_animal ,
	cat_gatos.nombre as nombre_animal ,
	cat_gastos.concepto ,
	cat_gastos.fecha_gasto ,
	cat_gastos.importe
from
	cat_cuidadores
inner join cat_gatos 
on
	cat_cuidadores.id_cuidador = cat_gatos.id_cuidador
inner join cat_gastos 
on
	cat_gatos.id_gato = cat_gastos.id_gato
UNION ALL
select
	cat_cuidadores.id_cuidador ,
	cat_cuidadores.nombre as cuidador ,
	'perro' as tipo_animal ,
	dog_perros.id_perro as id_animal ,
	dog_perros.nombre as nombre_animal ,
	dog_gastos.concepto ,
	dog_gastos.fecha_gasto ,
	dog_gastos.importe
from
	cat_cuidadores
inner join dog_perros
on
	cat_cuidadores.id_cuidador = dog_perros.id_cuidador
inner join dog_gastos 
on
	dog_perros.id_perro = dog_gastos.id_perro
order by
	id_cuidador ,
	tipo_animal ,
	id_animal ,
	nombre_animal ,
	concepto 
;

/*Apartado D*/

create or replace view vista_refugio as
select
	cat_cuidadores.id_cuidador ,
	cat_cuidadores.nombre as cuidador ,
	'gato' as tipo_animal ,
	cat_gatos.id_gato as id_animal ,
	cat_gatos.nombre as nombre_animal ,
	cat_gastos.concepto ,
	cat_gastos.fecha_gasto ,
	cat_gastos.importe
from
	cat_cuidadores
inner join cat_gatos 
on
	cat_cuidadores.id_cuidador = cat_gatos.id_cuidador
inner join cat_gastos 
on
	cat_gatos.id_gato = cat_gastos.id_gato
UNION ALL
select
	cat_cuidadores.id_cuidador ,
	cat_cuidadores.nombre as cuidador ,
	'perro' as tipo_animal ,
	dog_perros.id_perro as id_animal ,
	dog_perros.nombre as nombre_animal ,
	dog_gastos.concepto ,
	dog_gastos.fecha_gasto ,
	dog_gastos.importe
from
	cat_cuidadores
inner join dog_perros
on
	cat_cuidadores.id_cuidador = dog_perros.id_cuidador
inner join dog_gastos 
on
	dog_perros.id_perro = dog_gastos.id_perro
order by
	id_cuidador ,
	tipo_animal ,
	id_animal ,
	nombre_animal ,
	concepto 
;

/*Apartado E*/

select * from vista_refugio;

select 5 as orden, cuidador, tipo_animal, nombre_animal, concepto, fecha_gasto, importe
from vista_refugio
UNION ALL
select 4 as orden, cuidador, tipo_animal, nombre_animal, concepto, null, sum(importe)
from vista_refugio
GROUP BY orden, cuidador, tipo_animal, nombre_animal, concepto
UNION ALL
select 3 as orden, cuidador, tipo_animal, nombre_animal, null, null, sum(importe)
from vista_refugio
GROUP BY orden, cuidador, tipo_animal, nombre_animal
UNION ALL
select 2 as orden, cuidador, tipo_animal, null, null, null, sum(importe)
from vista_refugio
GROUP BY orden, cuidador, tipo_animal
UNION ALL
select 1 as orden, cuidador, null, null, null, null, sum(importe)
from vista_refugio
GROUP BY orden, cuidador
UNION ALL
select 0 as orden, null, null, null, null, null, sum(importe)
from vista_refugio
GROUP BY orden
ORDER BY cuidador, tipo_animal, nombre_animal, concepto, fecha_gasto
;

/*Apartado F*/

select
	cat_cuidadores.nombre as cuidador,
	cat_gatos.nombre as nombre_animal,
	cat_gastos.concepto,
	cat_gastos.importe
FROM
	cat_gatos
inner join cat_gastos 
on
	cat_gatos.id_gato = cat_gastos.id_gato
inner join cat_cuidadores 
on
	cat_gatos.id_cuidador = cat_cuidadores.id_cuidador
;

create or replace
view gatetes as
select
	cat_cuidadores.nombre as cuidador,
	cat_gatos.nombre as nombre_animal,
	cat_gastos.concepto,
	cat_gastos.importe
FROM
	cat_gatos
inner join cat_gastos 
on
	cat_gatos.id_gato = cat_gastos.id_gato
inner join cat_cuidadores 
on
	cat_gatos.id_cuidador = cat_cuidadores.id_cuidador
;

SELECT * FROM gatetes;

select cuidador, nombre_animal, concepto, importe
from gatetes
UNION ALL
select cuidador, nombre_animal, null, sum(importe)
from gatetes
group by cuidador, nombre_animal
UNION ALL
select cuidador, null, null, sum(importe)
from gatetes
group by cuidador
order by cuidador, nombre_animal, concepto
;

/*Apartado G*/

select
	dog_perros.nombre as nombre_animal,
	dog_gastos.concepto,
	cat_cuidadores.nombre as cuidador,
	dog_gastos.importe
from
	dog_perros
inner join dog_gastos
on
	dog_perros.id_perro = dog_gastos.id_perro
inner join cat_cuidadores
on
	dog_perros.id_cuidador = cat_cuidadores.id_cuidador
;

create or replace
view perretes as
select
	dog_perros.nombre as nombre_animal,
	dog_gastos.concepto,
	cat_cuidadores.nombre as cuidador,
	dog_gastos.importe
from
	dog_perros
inner join dog_gastos
on
	dog_perros.id_perro = dog_gastos.id_perro
inner join cat_cuidadores
on
	dog_perros.id_cuidador = cat_cuidadores.id_cuidador
;

select * from perretes

SELECT nombre_animal, concepto, cuidador, importe
from perretes
UNION ALL
SELECT nombre_animal, concepto, null, sum(importe)
from perretes
group by nombre_animal, concepto
UNION ALL 
SELECT nombre_animal, null, null, sum(importe)
from perretes
group by nombre_animal
order by nombre_animal, concepto, cuidador
;

/*EJERCICIO 1*/

/*Apartado A*/

select dog_perros.nombre, dog_perros.categoria, dog_gastos.concepto, dog_gastos.importe
from dog_perros 
left join dog_gastos
on dog_perros.id_perro=dog_gastos.id_perro and dog_perros.categoria = 'Cachorro'
;

/*Apartado B*/

select cat_gatos.nombre, cat_gatos.categoria, cat_gastos.concepto, cat_gastos.importe
from cat_gatos 
left join cat_gastos
on cat_gatos.id_gato=cat_gastos.id_gato and cat_gatos.categoria = 'Cachorro'
;


select
	'perro' as tipo,
	dog_perros.nombre,
	dog_perros.categoria,
	dog_gastos.concepto,
	dog_gastos.importe
from
	dog_perros
left join dog_gastos
on
	dog_perros.id_perro = dog_gastos.id_perro
	and dog_perros.categoria = 'Cachorro'
UNION ALL
select
	'gato' as tipo,
	cat_gatos.nombre,
	cat_gatos.categoria,
	cat_gastos.concepto,
	cat_gastos.importe
from
	cat_gatos
left join cat_gastos
on
	cat_gatos.id_gato = cat_gastos.id_gato
	and cat_gatos.categoria = 'Cachorro'
order by
	concepto
;

/*EJERCICIO 2*/

select cat_cuidadores.id_cuidador, GROUP_CONCAT(cat_gatos.nombre separator ', ') as lista_gatos
from cat_gatos 
inner join cat_cuidadores
on cat_cuidadores.id_cuidador=cat_gatos.id_cuidador
group by cat_cuidadores.id_cuidador
;

select cat_cuidadores.id_cuidador, GROUP_CONCAT(dog_perros.nombre separator ', ') as lista_perros
from dog_perros
inner join cat_cuidadores 
on cat_cuidadores.id_cuidador=dog_perros.id_cuidador 
group by cat_cuidadores.id_cuidador 
;

create or replace view tabla_gatos as
select cat_cuidadores.id_cuidador, GROUP_CONCAT(cat_gatos.nombre separator ', ') as lista_gatos
from cat_gatos 
inner join cat_cuidadores
on cat_cuidadores.id_cuidador=cat_gatos.id_cuidador
group by cat_cuidadores.id_cuidador
;

create or replace view tabla_perros as
select cat_cuidadores.id_cuidador, GROUP_CONCAT(dog_perros.nombre separator ', ') as lista_perros
from dog_perros
inner join cat_cuidadores 
on cat_cuidadores.id_cuidador=dog_perros.id_cuidador 
group by cat_cuidadores.id_cuidador 
;

select cat_cuidadores.nombre, tabla_gatos.lista_gatos, tabla_perros.lista_perros
from cat_cuidadores 
left join tabla_gatos
on cat_cuidadores.id_cuidador=tabla_gatos.id_cuidador 
left join tabla_perros
on cat_cuidadores.id_cuidador=tabla_perros.id_cuidador 
;

/*EJERCICIO 3*/

/*Apartado A*/

select 'Gato' as tipo_animal, cat_gatos.nombre as nombre_mascota, cat_gastos.importe 
from cat_gatos 
inner join cat_gastos 
on cat_gatos.id_gato = cat_gastos.id_gato
where cat_gastos.concepto = 'Veterinario'
UNION ALL
select 'Perro' as tipo_animal, dog_perros.nombre as nombre_mascota, dog_gastos.importe
from dog_perros 
inner join dog_gastos
on dog_perros.id_perro = dog_gastos.id_perro
where dog_gastos.concepto = 'Veterinario'
;

create or replace view gatos_y_perros as
select 'Gato' as tipo_animal, cat_gatos.nombre as nombre_mascota, cat_gastos.importe 
from cat_gatos 
inner join cat_gastos 
on cat_gatos.id_gato = cat_gastos.id_gato
where cat_gastos.concepto = 'Veterinario'
UNION ALL
select 'Perro' as tipo_animal, dog_perros.nombre as nombre_mascota, dog_gastos.importe
from dog_perros 
inner join dog_gastos
on dog_perros.id_perro = dog_gastos.id_perro
where dog_gastos.concepto = 'Veterinario'
;

select gatos_y_perros.tipo_animal, gatos_y_perros.nombre_mascota, sum(gatos_y_perros.importe) as gasto_veterinario
from gatos_y_perros
group by tipo_animal, nombre_mascota 
;

/*Apartado B*/

select gatos_y_perros.tipo_animal, gatos_y_perros.nombre_mascota, sum(gatos_y_perros.importe) as gasto_veterinario
from gatos_y_perros
group by tipo_animal, nombre_mascota 
order by tipo_animal 
;

select gatos_y_perros.tipo_animal, GROUP_CONCAT(DISTINCT gatos_y_perros.nombre_mascota separator ', '), sum(gatos_y_perros.importe) as gasto_veterinario
from gatos_y_perros
group by tipo_animal
;



select
	gatos_y_perros.tipo_animal,
	gatos_y_perros.nombre_mascota,
	sum(gatos_y_perros.importe) as gasto_veterinario
from
	gatos_y_perros
group by
	tipo_animal,
	nombre_mascota
UNION ALL
select
	gatos_y_perros.tipo_animal,
	GROUP_CONCAT(DISTINCT gatos_y_perros.nombre_mascota separator ', '),
	sum(gatos_y_perros.importe) as gasto_veterinario
from
	gatos_y_perros
group by
	tipo_animal
order by
	tipo_animal
;

/*EJERCICIO 4*/

/*Apartado A*/

select cat_cuidadores.nombre, cat_gatos.nombre
from cat_cuidadores 
left join cat_gatos
on cat_cuidadores.id_cuidador=cat_gatos.id_cuidador
;



select
	cat_cuidadores.nombre,
	case
		when cat_gatos.nombre is not null then "II ciclo de apoyo psicológico"
		else "PRL"
	end as curso
from
	cat_cuidadores
left join cat_gatos
on
	cat_cuidadores.id_cuidador = cat_gatos.id_cuidador
;


/*Apartado B*/

create or replace view curso_animal as
select
	cat_cuidadores.nombre,
	case
		when cat_gatos.nombre is not null then "II ciclo de apoyo psicológico"
		else "PRL"
	end as curso
from
	cat_cuidadores
left join cat_gatos
on
	cat_cuidadores.id_cuidador = cat_gatos.id_cuidador
;

select
	curso_animal.curso,
	count(nombre) as cantidad,
	case
		when curso = "PRL" then 150
		else 300
	end as precio,
	count(nombre) * case
		when curso = "PRL" then 150
		else 300
	end as total
from
	curso_animal
group by curso
;

/*EJERCICIO 5*/

select cat_gatos.id_cuidador, sum(cat_gastos.importe) as gastos_gatos
from cat_gatos
inner join cat_gastos 
on cat_gatos.id_gato = cat_gastos.id_gato
group by id_cuidador 
;

select dog_perros.id_cuidador, sum(dog_gastos.importe) as gastos_perros
from dog_perros
inner join dog_gastos
on dog_perros.id_perro = dog_gastos.id_perro
group by id_cuidador 
;

create or replace view miau as
select cat_gatos.id_cuidador, sum(cat_gastos.importe) as gastos_gatos
from cat_gatos
inner join cat_gastos 
on cat_gatos.id_gato = cat_gastos.id_gato
group by id_cuidador 
;

create or replace view guau as
select dog_perros.id_cuidador, sum(dog_gastos.importe) as gastos_perros
from dog_perros
inner join dog_gastos
on dog_perros.id_perro = dog_gastos.id_perro
group by id_cuidador 
;

select
	cat_cuidadores.id_cuidador,
	cat_cuidadores.nombre as cuidador,
	miau.gastos_gatos,
	guau.gastos_perros,
	(miau.gastos_gatos + guau.gastos_perros) as gasto_total
from
	cat_cuidadores
left join miau
on
	cat_cuidadores.id_cuidador = miau.id_cuidador
left join guau
on
	cat_cuidadores.id_cuidador = guau.id_cuidador
;

/*EJERCICIO 6*/

select prov_proveedores.nombre
from prov_proveedores
inner join prov_precios
on prov_proveedores.id_proveedor = prov_precios.id_proveedor
inner join prov_alimentos
on prov_precios.id_alimento = prov_alimentos.id_alimento
where prov_alimentos.nombre = 'Pienso Premium'
;

/*EJERCICIO 7*/

select p.nombre, pr.precio_unitario
from prov_proveedores p
inner join prov_precios pr
on p.id_proveedor = pr.id_proveedor
where pr.id_alimento = 10
and pr.precio_unitario < any (
select pr2.precio_unitario
from prov_precios pr2
where pr2.id_alimento = 10 
and pr2.id_proveedor <> pr.id_proveedor)
;

/*EJERCICIO 8*/

select p.nombre, pr.precio_unitario
from prov_proveedores p
inner join prov_precios pr
on p.id_proveedor = pr.id_proveedor
where pr.id_alimento = 10
and pr.precio_unitario <= all (
select pr2.precio_unitario
from prov_precios pr2
where pr2.id_alimento = 10)
;