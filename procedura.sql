DELIMITER $$

CREATE PROCEDURE insert_vehicle (
    IN p_model VARCHAR(50),
    IN p_speed INT,
    IN p_horse_power INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Chyba při vkládání záznamu' AS error_message;
    END;

    START TRANSACTION;

    INSERT INTO vehicle (model, speed, horse_power)
    VALUES (p_model, p_speed, p_horse_power);

    COMMIT;
END$$

DELIMITER ;
