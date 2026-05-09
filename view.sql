-- ParkUp Views
-- CSE 412 Phase 03 - Group 01

CREATE VIEW AvailableSpots AS
SELECT ps.SpotID, ps.SpotLabel, ps.SpotType, pl.Name AS LotName
FROM ParkingSpot ps
JOIN ParkingLot pl ON ps.LotID = pl.LotID
WHERE ps.Status = 'Available';
