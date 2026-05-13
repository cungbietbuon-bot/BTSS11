DELIMITER $$

CREATE PROCEDURE ProcessPrescription(
    IN p_patient_id INT,
    IN p_medicine_id INT,
    IN p_quantity INT,
    IN p_discount_code VARCHAR(50),
    OUT p_message VARCHAR(100)
)
BEGIN

    DECLARE v_price DECIMAL(10,2);
    DECLARE v_stock INT;
    DECLARE v_total DECIMAL(10,2);

    SELECT price, stock
    INTO v_price, v_stock
    FROM Medicines
    WHERE medicine_id = p_medicine_id;

    IF p_quantity > v_stock THEN

        SET p_message =
        'Thất bại: Kho không đủ thuốc';

    ELSE

        SET v_total = p_quantity * v_price;

        IF p_discount_code = 'NV-RIKKEI' THEN
            SET v_total = v_total * 0.5;
        END IF;

        UPDATE Medicines
        SET stock = stock - p_quantity
        WHERE medicine_id = p_medicine_id;

        UPDATE Patient_Invoices
        SET total_due = total_due + v_total
        WHERE patient_id = p_patient_id;

        SET p_message =
        'Thành công: Đã xử lý đơn thuốc';

    END IF;

END $$

DELIMITER ;