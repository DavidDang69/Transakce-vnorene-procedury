CREATE TABLE hockeyPlayer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fname VARCHAR(30) NOT NULL,
    lname VARCHAR(50) NOT NULL,
    team VARCHAR(50) NOT NULL
);

DELIMITER $$

CREATE PROCEDURE insert_player(
    IN p_fname VARCHAR(30),
    IN p_lname VARCHAR(50),
    IN p_team VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Chyba při vkládání záznamu' AS zprava;
    END;

    START TRANSACTION;
    INSERT INTO hockeyPlayer (fname, lname, team)
    VALUES (p_fname, p_lname, p_team);
    COMMIT;
END $$

DELIMITER ;

CALL insert_player('David', 'Pastrňák', 'Boston Bruins');
-- Tento příkaz proběhne v pořádku, hráč se vloží do tabulky.

CALL insert_player('Pavel', 'Zacha', NULL);
-- Tento příkaz selže, protože sloupec team má nastaveno NOT NULL.
-- Nastane SQL EXCEPTION → provede se ROLLBACK a vypíše se "Chyba při vkládání záznamu".
