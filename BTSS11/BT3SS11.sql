DELIMITER $$

CREATE PROCEDURE CalculatePatientBill(
    IN p_total_cost DECIMAL(12,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN

    IF p_total_cost < 0 THEN

        SET p_final_amount = 0;
        SET p_message = 'Loi: Chi phi khong hop le';

    ELSE

        IF p_patient_type = 'BHYT' THEN

            SET p_final_amount = p_total_cost * 0.2;

        ELSEIF p_patient_type = 'VIP' THEN

            SET p_final_amount = p_total_cost * 0.9;

        ELSE

            SET p_final_amount = p_total_cost;

        END IF;

        SET p_message = 'Da tinh toan xong';

    END IF;

END $$

DELIMITER ;