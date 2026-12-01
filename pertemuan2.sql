INSERT INTO Pelanggan (NamaDepan, NamaBelakang, Email, NoTelepon)
VALUES
('Yeska', 'Sinar', 'yeska@gmail.com', '08123456789'),
('Fairuz','Maulana', 'fairuz@gmail.com', '08123345678');



SELECT * FROM Pelanggan;


UPDATE Pelanggan
SET Email = 'stalin@gmail.com'
WHERE PelangganID = 1;


BEGIN TRANSACTION
DELETE FROM Pelanggan
WHERE PelangganID = 2;

PRINT 'data pelanggan setelah tidak sengaja terhapus'
SELECT PelangganID, NamaDepan, NamaBelakang, Email, NoTelepon FROM Pelanggan;

ROLLBACK TRANSACTION;
SELECT PelangganID, NamaDepan, NamaBelakang, Email, NoTelepon FROM Pelanggan;