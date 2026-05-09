-- ParkUp Sample Data
-- CSE 412 Phase 02 - Group 01

-- User data
INSERT INTO "User" (UserID, FullName, Email, Password, Phone, Role, CreatedAt) VALUES
(1, 'Ravi Kumar', 'ravi.kumar@gmail.com', 'ravi123', '480-739-2241', 'Driver', '2025-01-10 09:00:00'),
(2, 'Neha Sharma', 'neha.sharma@gmail.com', 'neha456', '602-814-5539', 'Driver', '2025-01-18 14:00:00'),
(3, 'Karan Patel', 'kpatel92@yahoo.com', 'karan789', '480-227-6618', 'Driver', '2025-02-03 10:30:00'),
(4, 'Pooja Reddy', 'pooja.reddy@asu.edu', 'pooja321', '623-491-7723', 'Driver', '2025-02-14 08:00:00'),
(5, 'Arjun Nair', 'arjunnair@gmail.com', 'arjun007', '480-556-3347', 'Driver', '2025-02-25 11:00:00'),
(6, 'Suresh Ops', 'suresh.ops@parkup.com', 'ops2024', '602-338-9901', 'Operator', '2024-12-01 09:00:00'),
(7, 'Meena Lots', 'meena.lots@parkup.com', 'meena111', '480-774-2256', 'Operator', '2024-12-10 10:00:00'),
(8, 'Admin User', 'admin@parkup.com', 'admin000', NULL, 'Admin', '2024-11-15 08:00:00');

-- Vehicle data
INSERT INTO Vehicle (VehicleID, UserID, PlateNumber, Make, Model, Color) VALUES
(1, 1, 'AZ-RKM-4421', 'Toyota', 'Camry', 'Silver'),
(2, 2, 'AZ-NHS-7734', 'Honda', 'Civic', 'Blue'),
(3, 3, 'AZ-KPT-2918', 'Ford', 'Mustang', 'Red'),
(4, 4, 'AZ-PRD-5503', 'Tesla', 'Model 3', 'White'),
(5, 5, 'AZ-ANR-8812', 'Chevy', 'Bolt', 'Black'),
(6, 1, 'AZ-RKM-1193', 'Nissan', 'Altima', 'Gray');

-- ParkingLot data
INSERT INTO ParkingLot (LotID, Name, Address, Latitude, Longitude, HoursOpen, HoursClose) VALUES
(1, 'Downtown Tempe Garage', '101 Mill Ave, Tempe, AZ 85281', 33.4255, -111.9400, '06:00', '23:00'),
(2, 'ASU Lot 59', '699 S Mill Ave, Tempe, AZ 85281', 33.4180, -111.9350, '07:00', '22:00'),
(3, 'Scottsdale Fashion Lot', '7014 E Camelback Rd, Scottsdale, AZ', 33.5093, -111.9253, '08:00', '21:00'),
(4, 'Phoenix Sky Harbor P3', '3400 E Sky Harbor Blvd, Phoenix, AZ', 33.4373, -112.0078, '00:00', '23:59');

-- ParkingSpot data
INSERT INTO ParkingSpot (SpotID, LotID, SpotLabel, SpotType, IsActive, Status) VALUES
(1, 1, 'A01', 'Regular', 'true', 'Available'),
(2, 1, 'A02', 'Regular', 'true', 'Available'),
(3, 1, 'A03', 'EV', 'true', 'Available'),
(4, 1, 'A04', 'Handicap', 'true', 'Available'),
(5, 1, 'A05', 'Reserved', 'true', 'Reserved'),
(6, 2, 'B01', 'Regular', 'true', 'Available'),
(7, 2, 'B02', 'Regular', 'true', 'Occupied'),
(8, 2, 'B03', 'EV', 'true', 'Available'),
(9, 2, 'B04', 'Handicap', 'true', 'OutOfService'),
(10, 3, 'C01', 'Regular', 'true', 'Available'),
(11, 3, 'C02', 'Regular', 'true', 'Available'),
(12, 3, 'C03', 'EV', 'true', 'Reserved'),
(13, 4, 'D01', 'Regular', 'true', 'Available'),
(14, 4, 'D02', 'Regular', 'true', 'Occupied'),
(15, 4, 'D03', 'Reserved', 'true', 'Reserved');

-- Device data
INSERT INTO Device (DeviceID, LotID, SpotID, DeviceType, Status, InstalledAt) VALUES
(1, 1, NULL, 'GateCounter', 'Active', '2024-09-05 10:30:00'),
(2, 1, 3, 'Sensor', 'Active', '2024-09-18 14:15:00'),
(3, 2, 7, 'Sensor', 'Active', '2024-10-07 09:45:00'),
(4, 2, NULL, 'GateCounter', 'Inactive', '2024-07-12 11:00:00'),
(5, 3, 12, 'Sensor', 'Active', '2024-12-03 13:20:00'),
(6, 4, NULL, 'Manual', 'Active', '2025-02-06 08:30:00');

-- PricingPlan data
INSERT INTO PricingPlan (PricingID, LotID, PlanType, RateAmount, Currency, EffectiveFrom, EffectiveTo) VALUES
(1, 1, 'Hourly', 3.50, 'USD', '2025-01-01 06:00:00', NULL),
(2, 1, 'Daily', 25.00, 'USD', '2025-01-01 06:00:00', NULL),
(3, 2, 'Hourly', 2.00, 'USD', '2025-01-01 07:00:00', NULL),
(4, 2, 'Flat', 10.00, 'USD', '2025-01-01 07:00:00', '2025-03-01 07:00:00'),
(5, 3, 'Hourly', 5.00, 'USD', '2025-02-01 08:00:00', NULL),
(6, 4, 'Daily', 30.00, 'USD', '2025-03-01 00:00:00', NULL);

-- Reservation data
INSERT INTO Reservation (ReservationID, UserID, VehicleID, SpotID, StartTime, EndTime, Status, CreatedAt) VALUES
(1, 1, 1, 1, '2025-03-10 09:00:00', '2025-03-10 12:00:00', 'Completed', '2025-03-09 21:14:00'),
(2, 2, 2, 6, '2025-03-12 10:00:00', '2025-03-12 12:00:00', 'Completed', '2025-03-11 17:43:00'),
(3, 3, 3, 10, '2025-04-05 09:00:00', '2025-04-05 13:00:00', 'Confirmed', '2025-04-03 16:22:00'),
(4, 4, 4, 5, '2025-02-20 10:00:00', '2025-02-20 12:00:00', 'Cancelled', '2025-02-19 08:55:00'),
(5, 5, 5, 12, '2025-04-06 08:00:00', '2025-04-06 09:00:00', 'Confirmed', '2025-04-04 11:37:00'),
(6, 1, 6, 13, '2025-03-20 08:00:00', '2025-03-20 13:00:00', 'Completed', '2025-03-19 09:08:00'),
(7, 2, 2, 8, '2025-04-07 14:00:00', '2025-04-07 16:00:00', 'Pending', '2025-04-04 10:51:00');

-- ParkingSession data
INSERT INTO ParkingSession (SessionID, UserID, VehicleID, SpotID, ReservationID, CheckInTime, CheckOutTime, Status) VALUES
(1, 1, 1, 1, 1, '2025-03-10 09:07:00', '2025-03-10 11:52:00', 'Completed'),
(2, 2, 2, 6, 2, '2025-03-12 10:03:00', '2025-03-12 11:48:00', 'Completed'),
(3, 1, 6, 13, 6, '2025-03-20 08:11:00', '2025-03-20 12:44:00', 'Completed'),
(4, 3, 3, 7, NULL, '2025-04-04 08:22:00', NULL, 'Active');

-- SpotStatusLog data
INSERT INTO SpotStatusLog (StatusLogID, SpotID, DeviceID, Status, RecordedAt) VALUES
(1, 1, NULL, 'Available', '2025-03-09 08:00:00'),
(2, 1, NULL, 'Reserved', '2025-03-10 08:30:00'),
(3, 1, NULL, 'Occupied', '2025-03-10 09:07:00'),
(4, 1, NULL, 'Available', '2025-03-10 11:52:00'),
(5, 7, 3, 'Available', '2025-03-11 07:00:00'),
(6, 7, 3, 'Occupied', '2025-04-04 08:22:00'),
(7, 9, NULL, 'OutOfService', '2025-03-01 09:00:00'),
(8, 12, 5, 'Available', '2025-04-01 08:00:00'),
(9, 12, 5, 'Reserved', '2025-04-04 11:37:00'),
(10, 13, NULL, 'Available', '2025-03-19 08:00:00'),
(11, 13, NULL, 'Occupied', '2025-03-20 08:11:00'),
(12, 13, NULL, 'Available', '2025-03-20 12:44:00');

-- Payment data
INSERT INTO Payment (PaymentID, UserID, ReservationID, SessionID, Amount, PaymentMethod, Status, PaidAt, TransactionRef) VALUES
(1, 1, 1, 1, 10.50, 'Card', 'Paid', '2025-03-10 11:52:00', 'TXN2831'),
(2, 2, 2, 2, 7.00, 'Wallet', 'Paid', '2025-03-12 11:48:00', 'TXN4492'),
(3, 4, 4, NULL, 0.00, 'Card', 'Refunded', '2025-02-21 09:14:00', 'TXN1174'),
(4, 1, 6, 3, 22.50, 'Card', 'Paid', '2025-03-20 12:44:00', 'TXN6653'),
(5, 3, 3, NULL, 20.00, 'Card', 'Initiated', NULL, NULL),
(6, 5, 5, NULL, 5.00, 'Wallet', 'Initiated', NULL, NULL);

-- Password hashes update (Phase 03)
UPDATE "User" SET Password = 'ef92b778bafe771207965caba3a' WHERE UserID = 1;
UPDATE "User" SET Password = 'e10adc3949ba59abbe56e057f2' WHERE UserID = 2;
UPDATE "User" SET Password = '25f9e794323b453885f5181f1b' WHERE UserID = 3;
UPDATE "User" SET Password = '8621ffdbc5698829397d97767a' WHERE UserID = 4;
UPDATE "User" SET Password = 'b14a7b8059d9c055954c92674c' WHERE UserID = 5;
UPDATE "User" SET Password = 'afc5197f58b638ace94bd506c' WHERE UserID = 6;
UPDATE "User" SET Password = '3a7bd3e2360a3d29eea436fcfb' WHERE UserID = 7;
UPDATE "User" SET Password = '5cb322691c4c453b47ebf07749' WHERE UserID = 8;
