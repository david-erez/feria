use FERIA;
DELIMITER $$
CREATE PROCEDURE dml()
begin
insert into ciudad (id, nombre) values
(1, 'bogota'),
(2, 'medellin'),
(3, 'cali'),
(4, 'barranquilla'),
(5, 'cartagena'),
(6, 'manizales'),
(7, 'pereira'),
(8, 'cucuta'),
(9, 'neiva'),
(10, 'ibague');

insert into feria (id, id_ciudad, fecha_inicio, fecha_fin) values
(1, 1, '2025-05-01', '2025-05-07'),
(2, 2, '2025-06-10', '2025-06-15'),
(3, 3, '2025-07-01', '2025-07-05'),
(4, 4, '2025-08-12', '2025-08-18'),
(5, 5, '2025-09-01', '2025-09-06'),
(6, 6, '2025-10-05', '2025-10-11'),
(7, 7, '2025-11-01', '2025-11-07'),
(8, 8, '2025-12-01', '2025-12-08'),
(9, 9, '2026-01-10', '2026-01-15'),
(10, 10, '2026-02-01', '2026-02-06');

insert into empresa (id, nombre) values
(1, 'softech'),
(2, 'datacorp'),
(3, 'innova'),
(4, 'robotix'),
(5, 'neuronix'),
(6, 'cloudlab'),
(7, 'cybermax'),
(8, 'iotglobal'),
(9, 'virtualsoft'),
(10, 'greenware');

insert into tematica (id, nombre) values
(1, 'software'),
(2, 'hardware'),
(3, 'robotica'),
(4, 'iot'),
(5, 'realidad virtual'),
(6, 'inteligencia artificial'),
(7, 'ciberseguridad'),
(8, 'cloud computing'),
(9, 'videojuegos'),
(10, 'energia renovable');

insert into pabellon (id, id_tematica, nombre) values
(1, 1, 'pabellon software'),
(2, 2, 'pabellon hardware'),
(3, 3, 'pabellon robotica'),
(4, 4, 'pabellon iot'),
(5, 5, 'pabellon vr'),
(6, 6, 'pabellon ia'),
(7, 7, 'pabellon seguridad'),
(8, 8, 'pabellon nube'),
(9, 9, 'pabellon gaming'),
(10, 10, 'pabellon energia');

insert into stand (id, id_pabellon, id_empresa, nombre) values
(1, 1, 2, 'stand softech'),
(2, 1, 1, 'stand datacorp'),
(3, 2, 4, 'stand innova'),
(4, 2, 3, 'stand robotix'),
(5, 3, 6, 'stand neuronix'),
(6, 3, 5, 'stand cloudlab'),
(7, 4, 7, 'stand cybermax'),
(8, 4, 8, 'stand iotglobal'),
(9, 5, 10, 'stand virtualsoft'),
(10, 5, 9, 'stand greenware');

insert into responsable (id, nombre) values
(1, 'carlos mendez'),
(2, 'maria gomez'),
(3, 'jose lopez'),
(4, 'laura ruiz'),
(5, 'andres torres'),
(6, 'paula rojas'),
(7, 'martin diaz'),
(8, 'valentina arenas'),
(9, 'julian castro'),
(10, 'marcela reyes');

insert into producto (id, nombre) values
(1, 'sistema de gestion escolar'),
(2, 'plataforma de comercio electronico'),
(3, 'robot humanoide'),
(4, 'sensor iot para agricultura'),
(5, 'simulador de realidad virtual'),
(6, 'modelo de ia para diagnostico medico'),
(7, 'firewall de ultima generacion'),
(8, 'solucion de nube hibrida'),
(9, 'videojuego de aventura vr'),
(10, 'panel solar inteligente');

insert into responsable_producto (id_responsable, id_producto) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

insert into visitante (id, tipo_registro, nombre, email, telefono) values
(1, 'linea', 'sofia perez', 'sofia@mail.com', 30011111),
(2, 'linena', 'juan garcia', 'juan@mail.com', 30022222),
(3, 'linea', 'camila suarez', 'camila@mail.com', 30033333),
(4, 'precensial', 'felipe rodriguez', 'felipe@mail.com', 30044444),
(5, 'precensial', 'isabela moreno', 'isabela@mail.com', 30055555),
(6, 'presencial', 'mateo ramirez', 'mateo@mail.com', 30066666),
(7, 'presencial', 'valeria lopez', 'valeria@mail.com', 30077777),
(8, 'liena', 'sebastian rios', 'sebastian@mail.com', 30088888),
(9, 'linea', 'diana martinez', 'diana@mail.com', 30099999),
(10, 'linea', 'ricardo ortiz', 'ricardo@mail.com', 3010000);

insert into entrada (id, id_visitante, nombre) values
(1, 1, 'entrada vip full access'),
(2, 2, 'entrada general'),
(3, 3, 'entrada estudiante'),
(4, 4, 'entrada general'),
(5, 5, 'entrada vip'),
(6, 6, 'entrada general'),
(7, 7, 'entrada estudiante'),
(8, 8, 'entrada general'),
(9, 9, 'entrada vip'),
(10, 10, 'entrada general');

insert into ponente (id, nombre) values
(1, 'alejandro torres'),
(2, 'mariana gomez'),
(3, 'santiago lara'),
(4, 'carolina ruiz'),
(5, 'pedro mejia'),
(6, 'natalia cardona'),
(7, 'gustavo vargas'),
(8, 'angela morales'),
(9, 'diego pineda'),
(10, 'veronica arias');

insert into charla (id, id_empresa, id_producto, nombre) values
(1, 1, 1, 'charla sobre gestion escolar digital'),
(2, 2, 2, 'charla sobre comercio electronico'),
(3, 3, 3, 'charla sobre robotica'),
(4, 4, 4, 'charla sobre iot'),
(5, 5, 5, 'charla sobre realidad virtual'),
(6, 6, 6, 'charla sobre inteligencia artificial'),
(7, 7, 7, 'charla sobre ciberseguridad'),
(8, 8, 8, 'charla sobre cloud computing'),
(9, 9, 9, 'charla sobre videojuegos vr'),
(10, 10, 10, 'charla sobre energia renovable');

insert into demostracion (id, id_producto, nombre) values
(1, 1, 'demo de gestion escolar'),
(2, 2, 'demo de ecommerce'),
(3, 3, 'demo robot humanoide'),
(4, 4, 'demo sensor iot'),
(5, 5, 'demo simulador vr'),
(6, 6, 'demo ia diagnostico'),
(7, 7, 'demo firewall'),
(8, 8, 'demo nube hibrida'),
(9, 9, 'demo videojuego vr'),
(10, 10, 'demo panel solar');

insert into charla_visitante (id_charla, id_visitante) values
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 3),
(6, 4),
(7, 5),
(8, 6),
(9, 7),
(10, 8);

insert into demostracion_visitante (id_demostracion, id_visitante) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);
update producto set id_stand = 1 where id = 1; 
update producto set id_stand = 2 where id = 2; 
update producto set id_stand = 3 where id = 3; 
update producto set id_stand = 4 where id = 4; 
update producto set id_stand = 5 where id = 5; 
update producto set id_stand = 6 where id = 6; 
update producto set id_stand = 7 where id = 7; 
update producto set id_stand = 8 where id = 8; 
update producto set id_stand = 9 where id = 9; 
update producto set id_stand = 10 where id = 10; 

END $$
DELIMITER ;
