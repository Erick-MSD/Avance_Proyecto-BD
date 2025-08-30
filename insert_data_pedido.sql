USE dark_kitchen;

INSERT INTO Pedido (id_plataforma, id_local, id_cliente, id_repartidor, fecha_hora, estatus) VALUES
(1, 1, 1, 1, '2025-08-30 12:00:00', 'CREADO'),
(2, 2, 2, 2, '2025-08-30 12:15:00', 'ACEPTADO'),
(3, 3, 3, 3, '2025-08-30 12:30:00', 'EN_PREPARACION'),
(4, 4, 4, 4, '2025-08-30 12:45:00', 'EN_CAMINO'),
(5, 5, 5, 5, '2025-08-30 13:00:00', 'ENTREGADO');
