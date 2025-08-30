USE dark_kitchen;

INSERT INTO Promocion (tipo, valor, codigo, vigente_desde, vigente_hasta, activa) VALUES
('PCT', 10.00, 'PROMO10', '2025-08-01', '2025-08-31', 1),
('MONTO', 50.00, 'DESCUENTO50', '2025-08-15', '2025-09-15', 1),
('ENVIO', 0.00, 'ENVIOGRATIS', '2025-08-20', '2025-09-20', 1),
('PCT', 15.00, 'PROMO15', '2025-09-01', '2025-09-30', 1),
('MONTO', 30.00, 'DESCUENTO30', '2025-08-25', '2025-09-25', 1);
