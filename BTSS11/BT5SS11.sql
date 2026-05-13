DELIMITER $$

CREATE PROCEDURE FindAvailableBed(
    IN p_dept_id INT,
    OUT p_bed_id INT
)
BEGIN
    SELECT Bed_ID
    INTO p_bed_id
    FROM Beds
    WHERE Dept_ID = p_dept_id
      AND Status = 'Available'
    LIMIT 1;
END $$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE TransferPatientBed(
    IN p_patient_id INT,
    IN p_dept_id INT,
    OUT p_new_bed INT,
    OUT p_message VARCHAR(100)
)
BEGIN

    DECLARE v_status VARCHAR(20);
    DECLARE v_old_bed INT;

    IF NOT EXISTS (
        SELECT 1 FROM Departments
        WHERE Dept_ID = p_dept_id
    ) THEN

        SET p_message = 'Department not found';
        SET p_new_bed = NULL;

    ELSE

        SELECT Status, Bed_ID
        INTO v_status, v_old_bed
        FROM Patients
        WHERE Patient_ID = p_patient_id;

        IF v_status = 'Completed' THEN

            SET p_message = 'Patient already discharged';
            SET p_new_bed = NULL;

        ELSE

            CALL FindAvailableBed(
                p_dept_id,
                p_new_bed
            );

            IF p_new_bed IS NULL THEN

                SET p_message = 'No available bed';

            ELSE

                START TRANSACTION;

                UPDATE Beds
                SET Status = 'Available'
                WHERE Bed_ID = v_old_bed;

                UPDATE Patients
                SET Bed_ID = p_new_bed
                WHERE Patient_ID = p_patient_id;

                UPDATE Beds
                SET Status = 'Occupied'
                WHERE Bed_ID = p_new_bed;

                COMMIT;

                SET p_message = 'Transfer success';

            END IF;

        END IF;

    END IF;

END $$

DELIMITER ;
