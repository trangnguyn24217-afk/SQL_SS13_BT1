UPDATE Appointments
SET appointment_date = '2024-07-15 09:00:00'
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lich kham khong duoc dat trong qua khu';
    END IF;
END //

DELIMITER ;

UPDATE Appointments
SET appointment_date = '2023-01-01 08:00:00'
WHERE appointment_id = 104;

UPDATE Appointments
SET appointment_date = '2027-12-20 10:30:00'
WHERE appointment_id = 104;