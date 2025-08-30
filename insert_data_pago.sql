USE dark_kitchen;

INSERT INTO Pago (id_pedido, metodo, monto, autorizado, referencia, fecha_hora) VALUES
(1, 'TARJETA', 241.00, 1, 'REF12345', '2025-08-30 12:05:00'),
(2, 'EFECTIVO', 150.00, 1, 'REF23456', '2025-08-30 12:20:00'),
(3, 'WALLET', 360.00, 1, 'REF34567', '2025-08-30 12:40:00'),
(4, 'TARJETA', 110.00, 1, 'REF45678', '2025-08-30 12:50:00'),
(5, 'TRANSFERENCIA', 170.00, 1, 'REF56789', '2025-08-30 13:10:00');
