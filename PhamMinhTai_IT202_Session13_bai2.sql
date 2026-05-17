
USE RikkeiClinicDB;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventStatusRevert;


-- Tạo lại trigger đúng logic

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    -- Nếu lịch khám cũ đã Completed
    -- thì không cho phép sửa trạng thái nữa

    IF OLD.status = 'Completed' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Khong duoc thay doi lich kham da Completed';

    END IF;

END //

DELIMITER ;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;


UPDATE Appointments
SET status = 'Cancelled'
WHERE appointment_id = 105;


-- Kiểm tra dữ liệu

SELECT *
FROM Appointments;