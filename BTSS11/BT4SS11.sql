DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN

    DECLARE v_count INT DEFAULT 0;

    IF p_patient_id IS NULL AND p_phone IS NULL THEN

        SET p_total_debt = 0;
        SET p_message = 'Loi: Phai nhap ID hoac Phone';

    ELSE

        IF p_patient_id IS NOT NULL THEN

            SELECT COUNT(*), COALESCE(Total_Debt, 0)
            INTO v_count, p_total_debt
            FROM Patients
            WHERE Patient_ID = p_patient_id;

        ELSE

            SELECT COUNT(*), COALESCE(Total_Debt, 0)
            INTO v_count, p_total_debt
            FROM Patients
            WHERE Phone = p_phone;

        END IF;

        IF v_count = 0 THEN

            SET p_total_debt = 0;
            SET p_message = 'Khong tim thay benh nhan';

        ELSE

            SET p_message = 'Tra cuu thanh cong';

        END IF;

    END IF;

END $$

DELIMITER ;