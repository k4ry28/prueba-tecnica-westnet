-- Tickets generados según las condiciones especificadas
-- Para cada cliente se crea un ticket de instalación inicial
-- Tickets adicionales según el estado del contrato

-- CLIENTE 18744 (Griselda Azucena Mayorga) - Contrato: low, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 5, 18744, 'cerrado (resuelto)', '2024-02-07 12:00:00 +00:00', '2024-02-07 12:00:00 +00:00', '2024-02-07 12:00:00 +00:00'),
(5, 4, 5, 18744, 'cerrado (resuelto)', '2024-03-10 12:00:00 +00:00', '2024-03-10 12:00:00 +00:00', '2024-03-10 12:00:00 +00:00'),
(3, 10, 4, 18744, 'cerrado (resuelto)', '2024-04-15 12:00:00 +00:00', '2024-04-15 12:00:00 +00:00', '2024-04-15 12:00:00 +00:00'),
(6, 6, 9, 18744, 'cerrado (resuelto)', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00');

-- CLIENTE 18745 (Maria Paula Olave) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 5, 18745, 'cerrado (resuelto)', '2024-02-09 12:00:00 +00:00', '2024-02-09 12:00:00 +00:00', '2024-02-09 12:00:00 +00:00'),
(5, 4, 7, 18745, 'cerrado (resuelto)', '2024-03-15 12:00:00 +00:00', '2024-03-15 12:00:00 +00:00', '2024-03-15 12:00:00 +00:00'),
(3, 10, 4, 18745, 'cerrado (resuelto)', '2024-04-20 12:00:00 +00:00', '2024-04-20 12:00:00 +00:00', '2024-04-20 12:00:00 +00:00'),
(7, 8, 8, 18745, 'cerrado (resuelto)', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00');

-- CLIENTE 18748 (Luis Daniel Bravo) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 7, 18748, 'cerrado (resuelto)', '2024-02-12 12:00:00 +00:00', '2024-02-12 12:00:00 +00:00', '2024-02-12 12:00:00 +00:00'),
(5, 8, 7, 18748, 'cerrado (resuelto)', '2024-03-18 12:00:00 +00:00', '2024-03-18 12:00:00 +00:00', '2024-03-18 12:00:00 +00:00'),
(4, 8, 5, 18748, 'cerrado (resuelto)', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00');

-- CLIENTE 18750 (Fabiana Lucia Tarantino) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 9, 18750, 'cerrado (resuelto)', '2024-02-17 12:00:00 +00:00', '2024-02-17 12:00:00 +00:00', '2024-02-17 12:00:00 +00:00'),
(5, 4, 9, 18750, 'cerrado (resuelto)', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00'),
(3, 10, 4, 18750, 'cerrado (resuelto)', '2024-05-05 12:00:00 +00:00', '2024-05-05 12:00:00 +00:00', '2024-05-05 12:00:00 +00:00'),
(7, 4, 4, 18750, 'cerrado (resuelto)', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00');

-- CLIENTE 18751 (Yesica Maria Gallos) - Contrato: low-process, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 5, 18751, 'cerrado (resuelto)', '2024-02-20 12:00:00 +00:00', '2024-02-20 12:00:00 +00:00', '2024-02-20 12:00:00 +00:00'),
(5, 8, 9, 18751, 'cerrado (resuelto)', '2024-03-30 12:00:00 +00:00', '2024-03-30 12:00:00 +00:00', '2024-03-30 12:00:00 +00:00'),
(3, 6, 4, 18751, 'cerrado (resuelto)', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00'),
(6, 10, 5, 18751, 'en curso', '2024-06-15 12:00:00 +00:00', '2024-06-15 12:00:00 +00:00', NULL);

-- CLIENTE 18752 (Mauricio Lucero) - Contrato: disabled, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18752, 'cerrado (resuelto)', '2024-02-25 12:00:00 +00:00', '2024-02-25 12:00:00 +00:00', '2024-02-25 12:00:00 +00:00');

-- CLIENTE 18759 (Rocio Florencia Quiroga) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 5, 18759, 'cerrado (resuelto)', '2024-02-28 12:00:00 +00:00', '2024-02-28 12:00:00 +00:00', '2024-02-28 12:00:00 +00:00'),
(5, 4, 5, 18759, 'cerrado (resuelto)', '2024-04-05 12:00:00 +00:00', '2024-04-05 12:00:00 +00:00', '2024-04-05 12:00:00 +00:00'),
(3, 10, 4, 18759, 'cerrado (resuelto)', '2024-05-15 12:00:00 +00:00', '2024-05-15 12:00:00 +00:00', '2024-05-15 12:00:00 +00:00');

-- CLIENTE 18760 (Angel David Rosales) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 9, 18760, 'cerrado (resuelto)', '2024-03-01 12:00:00 +00:00', '2024-03-01 12:00:00 +00:00', '2024-03-01 12:00:00 +00:00'),
(5, 4, 7, 18760, 'cerrado (resuelto)', '2024-04-08 12:00:00 +00:00', '2024-04-08 12:00:00 +00:00', '2024-04-08 12:00:00 +00:00'),
(4, 1, 5, 18760, 'cerrado (resuelto)', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00'),
(7, 8, 8, 18760, 'cerrado (no resuelto)', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00');

-- CLIENTE 18761 (Florencia Lorena Ramirez) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 9, 18761, 'cerrado (resuelto)', '2024-03-03 12:00:00 +00:00', '2024-03-03 12:00:00 +00:00', '2024-03-03 12:00:00 +00:00'),
(5, 8, 9, 18761, 'cerrado (resuelto)', '2024-04-10 12:00:00 +00:00', '2024-04-10 12:00:00 +00:00', '2024-04-10 12:00:00 +00:00'),
(3, 6, 4, 18761, 'cerrado (resuelto)', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00');

-- CLIENTE 18762 (Antonio Roberto Miranda) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 5, 18762, 'cerrado (resuelto)', '2024-03-07 12:00:00 +00:00', '2024-03-07 12:00:00 +00:00', '2024-03-07 12:00:00 +00:00'),
(5, 8, 9, 18762, 'cerrado (resuelto)', '2024-04-15 12:00:00 +00:00', '2024-04-15 12:00:00 +00:00', '2024-04-15 12:00:00 +00:00'),
(7, 8, 8, 18762, 'cerrado (resuelto)', '2024-05-30 12:00:00 +00:00', '2024-05-30 12:00:00 +00:00', '2024-05-30 12:00:00 +00:00');

-- CLIENTE 18764 (Walter Hernan Labake) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 6, 7, 18764, 'cerrado (resuelto)', '2024-03-10 12:00:00 +00:00', '2024-03-10 12:00:00 +00:00', '2024-03-10 12:00:00 +00:00'),
(5, 4, 7, 18764, 'cerrado (resuelto)', '2024-04-20 12:00:00 +00:00', '2024-04-20 12:00:00 +00:00', '2024-04-20 12:00:00 +00:00'),
(3, 10, 4, 18764, 'cerrado (resuelto)', '2024-06-05 12:00:00 +00:00', '2024-06-05 12:00:00 +00:00', '2024-06-05 12:00:00 +00:00'),
(4, 4, 2, 18764, 'en espera', '2024-07-10 12:00:00 +00:00', '2024-07-10 12:00:00 +00:00', NULL);

-- CLIENTE 18765 (Wilson Gabriel Tevez) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18765, 'cerrado (resuelto)', '2024-03-14 12:00:00 +00:00', '2024-03-14 12:00:00 +00:00', '2024-03-14 12:00:00 +00:00'),
(5, 8, 5, 18765, 'cerrado (resuelto)', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00'),
(7, 4, 4, 18765, 'cerrado (resuelto)', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00');

-- CLIENTE 18767 (Mariela Pamela Gelves) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 6, 5, 18767, 'cerrado (resuelto)', '2024-03-18 12:00:00 +00:00', '2024-03-18 12:00:00 +00:00', '2024-03-18 12:00:00 +00:00'),
(5, 4, 7, 18767, 'cerrado (resuelto)', '2024-04-30 12:00:00 +00:00', '2024-04-30 12:00:00 +00:00', '2024-04-30 12:00:00 +00:00'),
(3, 6, 4, 18767, 'cerrado (resuelto)', '2024-06-15 12:00:00 +00:00', '2024-06-15 12:00:00 +00:00', '2024-06-15 12:00:00 +00:00');

-- CLIENTE 18768 (Sergio Javier Urbina) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 9, 18768, 'cerrado (resuelto)', '2024-03-22 12:00:00 +00:00', '2024-03-22 12:00:00 +00:00', '2024-03-22 12:00:00 +00:00'),
(5, 4, 5, 18768, 'cerrado (resuelto)', '2024-05-05 12:00:00 +00:00', '2024-05-05 12:00:00 +00:00', '2024-05-05 12:00:00 +00:00'),
(4, 4, 5, 18768, 'cerrado (resuelto)', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00'),
(7, 4, 4, 18768, 'en curso', '2024-07-25 12:00:00 +00:00', '2024-07-25 12:00:00 +00:00', NULL);

-- CLIENTE 18773 (Majin Leo Gutierrez) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 5, 18773, 'cerrado (resuelto)', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00'),
(5, 8, 9, 18773, 'cerrado (resuelto)', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00'),
(3, 10, 4, 18773, 'cerrado (resuelto)', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00');

-- CLIENTE 18775 (Alberto Narciso Alvarez) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 6, 5, 18775, 'cerrado (resuelto)', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00', '2024-03-25 12:00:00 +00:00'),
(5, 8, 5, 18775, 'cerrado (resuelto)', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00', '2024-05-10 12:00:00 +00:00'),
(7, 8, 8, 18775, 'cerrado (resuelto)', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00', '2024-06-25 12:00:00 +00:00'),
(4, 8, 3, 18775, 'en espera', '2024-08-05 12:00:00 +00:00', '2024-08-05 12:00:00 +00:00', NULL);

-- CLIENTE 18777 (Sofia Joana Pino) - Contrato: low-process, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 9, 18777, 'cerrado (resuelto)', '2024-03-28 12:00:00 +00:00', '2024-03-28 12:00:00 +00:00', '2024-03-28 12:00:00 +00:00'),
(5, 8, 7, 18777, 'cerrado (resuelto)', '2024-05-15 12:00:00 +00:00', '2024-05-15 12:00:00 +00:00', '2024-05-15 12:00:00 +00:00'),
(3, 10, 4, 18777, 'cerrado (resuelto)', '2024-06-30 12:00:00 +00:00', '2024-06-30 12:00:00 +00:00', '2024-06-30 12:00:00 +00:00'),
(6, 10, 2, 18777, 'en espera', '2024-08-15 12:00:00 +00:00', '2024-08-15 12:00:00 +00:00', NULL);

-- CLIENTE 18779 (Rosalia Tavera) - Contrato: draft, Tecnología: NULL
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 2, 18779, 'nuevo', '2024-04-01 12:00:00 +00:00', '2024-04-01 12:00:00 +00:00', NULL);

-- CLIENTE 18782 (Betiana Mariel Estronti) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18782, 'cerrado (resuelto)', '2024-04-05 12:00:00 +00:00', '2024-04-05 12:00:00 +00:00', '2024-04-05 12:00:00 +00:00'),
(5, 4, 9, 18782, 'cerrado (resuelto)', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00'),
(3, 6, 4, 18782, 'cerrado (resuelto)', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00');

-- CLIENTE 18783 (Belen Luci) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 5, 18783, 'cerrado (resuelto)', '2024-04-08 12:00:00 +00:00', '2024-04-08 12:00:00 +00:00', '2024-04-08 12:00:00 +00:00'),
(5, 4, 7, 18783, 'cerrado (resuelto)', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00', '2024-05-25 12:00:00 +00:00'),
(7, 4, 4, 18783, 'cerrado (resuelto)', '2024-07-10 12:00:00 +00:00', '2024-07-10 12:00:00 +00:00', '2024-07-10 12:00:00 +00:00'),
(4, 4, 5, 18783, 'en curso', '2024-08-15 12:00:00 +00:00', '2024-08-15 12:00:00 +00:00', NULL);

-- CLIENTE 18784 (Mario Daniel Bracamonte) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 7, 18784, 'cerrado (resuelto)', '2024-04-12 12:00:00 +00:00', '2024-04-12 12:00:00 +00:00', '2024-04-12 12:00:00 +00:00'),
(5, 8, 7, 18784, 'cerrado (resuelto)', '2024-05-30 12:00:00 +00:00', '2024-05-30 12:00:00 +00:00', '2024-05-30 12:00:00 +00:00'),
(3, 10, 4, 18784, 'cerrado (resuelto)', '2024-07-15 12:00:00 +00:00', '2024-07-15 12:00:00 +00:00', '2024-07-15 12:00:00 +00:00');

-- CLIENTE 18785 (Marisel Valderrama) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 7, 18785, 'cerrado (resuelto)', '2024-04-17 12:00:00 +00:00', '2024-04-17 12:00:00 +00:00', '2024-04-17 12:00:00 +00:00'),
(5, 4, 9, 18785, 'cerrado (resuelto)', '2024-06-05 12:00:00 +00:00', '2024-06-05 12:00:00 +00:00', '2024-06-05 12:00:00 +00:00'),
(4, 8, 5, 18785, 'cerrado (resuelto)', '2024-07-20 12:00:00 +00:00', '2024-07-20 12:00:00 +00:00', '2024-07-20 12:00:00 +00:00'),
(7, 8, 8, 18785, 'en espera', '2024-08-25 12:00:00 +00:00', '2024-08-25 12:00:00 +00:00', NULL);

-- CLIENTE 18786 (Erica Elizabeth Nievas) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 9, 18786, 'cerrado (resuelto)', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00', '2024-04-25 12:00:00 +00:00'),
(5, 4, 7, 18786, 'cerrado (resuelto)', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00', '2024-06-10 12:00:00 +00:00'),
(3, 6, 4, 18786, 'cerrado (resuelto)', '2024-07-25 12:00:00 +00:00', '2024-07-25 12:00:00 +00:00', '2024-07-25 12:00:00 +00:00');

-- CLIENTE 18787 (Raul Alfredo Mercadona) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18787, 'cerrado (resuelto)', '2024-05-02 12:00:00 +00:00', '2024-05-02 12:00:00 +00:00', '2024-05-02 12:00:00 +00:00'),
(5, 4, 9, 18787, 'cerrado (resuelto)', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00'),
(7, 8, 8, 18787, 'cerrado (resuelto)', '2024-08-05 12:00:00 +00:00', '2024-08-05 12:00:00 +00:00', '2024-08-05 12:00:00 +00:00'),
(4, 4, 5, 18787, 'en curso', '2024-09-12 12:00:00 +00:00', '2024-09-12 12:00:00 +00:00', NULL);

-- CLIENTE 18790 (Nancy Mabel Funes) - Contrato: low, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 5, 18790, 'cerrado (resuelto)', '2024-05-17 12:00:00 +00:00', '2024-05-17 12:00:00 +00:00', '2024-05-17 12:00:00 +00:00'),
(5, 8, 9, 18790, 'cerrado (resuelto)', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00'),
(3, 10, 4, 18790, 'cerrado (resuelto)', '2024-08-20 12:00:00 +00:00', '2024-08-20 12:00:00 +00:00', '2024-08-20 12:00:00 +00:00'),
(6, 6, 7, 18790, 'cerrado (resuelto)', '2024-10-04 12:00:00 +00:00', '2024-10-04 12:00:00 +00:00', '2024-10-04 12:00:00 +00:00');

-- CLIENTE 18791 (Marina Nadia Torres) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 5, 18791, 'cerrado (resuelto)', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00', '2024-05-20 12:00:00 +00:00'),
(5, 4, 5, 18791, 'cerrado (resuelto)', '2024-07-10 12:00:00 +00:00', '2024-07-10 12:00:00 +00:00', '2024-07-10 12:00:00 +00:00'),
(3, 6, 4, 18791, 'cerrado (resuelto)', '2024-08-25 12:00:00 +00:00', '2024-08-25 12:00:00 +00:00', '2024-08-25 12:00:00 +00:00'),
(7, 4, 4, 18791, 'en espera', '2024-10-10 12:00:00 +00:00', '2024-10-10 12:00:00 +00:00', NULL);

-- CLIENTE 18792 (Melisa Estefania Lopez) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18792, 'cerrado (resuelto)', '2024-06-01 12:00:00 +00:00', '2024-06-01 12:00:00 +00:00', '2024-06-01 12:00:00 +00:00'),
(5, 4, 5, 18792, 'cerrado (resuelto)', '2024-07-20 12:00:00 +00:00', '2024-07-20 12:00:00 +00:00', '2024-07-20 12:00:00 +00:00'),
(4, 8, 5, 18792, 'cerrado (resuelto)', '2024-09-05 12:00:00 +00:00', '2024-09-05 12:00:00 +00:00', '2024-09-05 12:00:00 +00:00');

-- CLIENTE 18793 (Sandra Gisel Contreras) - Contrato: disabled, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 7, 18793, 'cerrado (resuelto)', '2024-06-06 12:00:00 +00:00', '2024-06-06 12:00:00 +00:00', '2024-06-06 12:00:00 +00:00');

-- CLIENTE 18794 (Kevin Leandro Toledo) - Contrato: active, Tecnología: Wireless
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 9, 18794, 'cerrado (resuelto)', '2024-06-11 12:00:00 +00:00', '2024-06-11 12:00:00 +00:00', '2024-06-11 12:00:00 +00:00'),
(5, 8, 9, 18794, 'cerrado (resuelto)', '2024-07-30 12:00:00 +00:00', '2024-07-30 12:00:00 +00:00', '2024-07-30 12:00:00 +00:00'),
(3, 10, 4, 18794, 'cerrado (resuelto)', '2024-09-16 12:00:00 +00:00', '2024-09-16 12:00:00 +00:00', '2024-09-16 12:00:00 +00:00'),
(7, 8, 8, 18794, 'cerrado (resuelto)', '2024-10-30 12:00:00 +00:00', '2024-10-30 12:00:00 +00:00', '2024-10-30 12:00:00 +00:00');

-- CLIENTE 18795 (Belen Garcia) - Contrato: draft, Tecnología: NULL
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 6, 3, 18795, 'nuevo', '2024-06-15 12:00:00 +00:00', '2024-06-15 12:00:00 +00:00', NULL);

-- CLIENTE 18796 (Luis Antonio Fernandez) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 10, 5, 18796, 'cerrado (resuelto)', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00', '2024-06-20 12:00:00 +00:00'),
(5, 8, 7, 18796, 'cerrado (resuelto)', '2024-08-10 12:00:00 +00:00', '2024-08-10 12:00:00 +00:00', '2024-08-10 12:00:00 +00:00'),
(3, 10, 4, 18796, 'cerrado (resuelto)', '2024-09-23 12:00:00 +00:00', '2024-09-23 12:00:00 +00:00', '2024-09-23 12:00:00 +00:00');

-- CLIENTE 18798 (Veronica Alejandra Guevara) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 9, 18798, 'cerrado (resuelto)', '2024-06-22 12:00:00 +00:00', '2024-06-22 12:00:00 +00:00', '2024-06-22 12:00:00 +00:00'),
(5, 8, 5, 18798, 'cerrado (resuelto)', '2024-08-15 12:00:00 +00:00', '2024-08-15 12:00:00 +00:00', '2024-08-15 12:00:00 +00:00'),
(7, 4, 4, 18798, 'cerrado (resuelto)', '2024-10-01 12:00:00 +00:00', '2024-10-01 12:00:00 +00:00', '2024-10-01 12:00:00 +00:00'),
(4, 4, 2, 18798, 'en espera', '2024-11-12 12:00:00 +00:00', '2024-11-12 12:00:00 +00:00', NULL);

-- CLIENTE 18802 (Sandra Guadalupe Vargas) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18802, 'cerrado (resuelto)', '2024-07-03 12:00:00 +00:00', '2024-07-03 12:00:00 +00:00', '2024-07-03 12:00:00 +00:00'),
(5, 4, 7, 18802, 'cerrado (resuelto)', '2024-08-26 12:00:00 +00:00', '2024-08-26 12:00:00 +00:00', '2024-08-26 12:00:00 +00:00'),
(3, 6, 4, 18802, 'cerrado (resuelto)', '2024-10-13 12:00:00 +00:00', '2024-10-13 12:00:00 +00:00', '2024-10-13 12:00:00 +00:00');

-- CLIENTE 18803 (Marcos Brian Quiroga) - Contrato: active, Tecnología: FTTH
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(2, 6, 7, 18803, 'cerrado (resuelto)', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00', '2024-07-05 12:00:00 +00:00'),
(5, 8, 9, 18803, 'cerrado (resuelto)', '2024-08-30 12:00:00 +00:00', '2024-08-30 12:00:00 +00:00', '2024-08-30 12:00:00 +00:00'),
(4, 8, 5, 18803, 'cerrado (resuelto)', '2024-10-15 12:00:00 +00:00', '2024-10-15 12:00:00 +00:00', '2024-10-15 12:00:00 +00:00'),
(7, 4, 4, 18803, 'en espera', '2024-11-30 12:00:00 +00:00', '2024-11-30 12:00:00 +00:00', NULL);

-- CLIENTE 18806 (Evelin Estefania Coria) - Contrato: draft, Tecnología: NULL
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 3, 18806, 'nuevo', '2024-07-07 12:00:00 +00:00', '2024-07-07 12:00:00 +00:00', NULL);

-- CLIENTE 18807 (Carlos Alejandro Cuesta Guevara) - Contrato: draft, Tecnología: NULL
INSERT INTO ticket (category_id, author_id, assigned_id, customer_id, status, created_at, updated_at, closed_at) VALUES 
(1, 10, 2, 18807, 'nuevo', '2024-07-11 12:00:00 +00:00', '2024-07-11 12:00:00 +00:00', NULL);
