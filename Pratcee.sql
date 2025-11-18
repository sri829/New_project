use mvr_attendance;
select * from zone_3_november_attendance;
SHOW COLUMNS FROM Zone_3_November_Attendance;
ALTER TABLE Zone_3_November_Attendance
MODIFY COLUMN Sl_No INT FIRST,
MODIFY COLUMN Plant_Id VARCHAR(20) AFTER Sl_No,
MODIFY COLUMN Plant_Name VARCHAR(100) AFTER Plant_Id,
MODIFY COLUMN Supervceing VARCHAR(100) AFTER Plant_Name,
MODIFY COLUMN NAME VARCHAR(100) AFTER Supervceing,
MODIFY COLUMN DESIGNATION VARCHAR(100) AFTER NAME,
MODIFY COLUMN DOJ_DDMMYYYY VARCHAR(20) AFTER DESIGNATION,
MODIFY COLUMN DOJ_MMDDYYYY VARCHAR(20) AFTER DOJ_DDMMYYYY,
MODIFY COLUMN `1` INT AFTER DOJ_MMDDYYYY,
MODIFY COLUMN `2` INT AFTER `1`,
MODIFY COLUMN `3` INT AFTER `2`,
MODIFY COLUMN `4` INT AFTER `3`,
MODIFY COLUMN `5` INT AFTER `4`,
MODIFY COLUMN `6` INT AFTER `5`,
MODIFY COLUMN `7` INT AFTER `6`,
MODIFY COLUMN `8` INT AFTER `7`,
MODIFY COLUMN `9` INT AFTER `8`,
MODIFY COLUMN `10` INT AFTER `9`,
MODIFY COLUMN `11` INT AFTER `10`,
MODIFY COLUMN `12` INT AFTER `11`,
MODIFY COLUMN `13` INT AFTER `12`,
MODIFY COLUMN `14` INT AFTER `13`,
MODIFY COLUMN `15` INT AFTER `14`,
MODIFY COLUMN `16` INT AFTER `15`,
MODIFY COLUMN `17` INT AFTER `16`,
MODIFY COLUMN `18` INT AFTER `17`,
MODIFY COLUMN `19` INT AFTER `18`,
MODIFY COLUMN `20` INT AFTER `19`,
MODIFY COLUMN `21` INT AFTER `20`,
MODIFY COLUMN `22` INT AFTER `21`,
MODIFY COLUMN `23` INT AFTER `22`,
MODIFY COLUMN `24` INT AFTER `23`,
MODIFY COLUMN `25` INT AFTER `24`,
MODIFY COLUMN `26` INT AFTER `25`,
MODIFY COLUMN `27` INT AFTER `26`,
MODIFY COLUMN `28` INT AFTER `27`,
MODIFY COLUMN `29` INT AFTER `28`,
MODIFY COLUMN `30` INT AFTER `29`,
MODIFY COLUMN TOTAL_WORKING_DAYS INT AFTER `30`;
select *from Zone_3_November_Attendance;
UPDATE Zone_3_November_Attendance t
JOIN (
    SELECT
        Sl_No,
        @rn   := @rn + 1                                                   AS new_Sl_No,
        @pid  := IF(Plant_Id    IS NULL, @pid,  Plant_Id)                  AS new_Plant_Id,
        @pnam := IF(Plant_Name  IS NULL, @pnam, Plant_Name)                AS new_Plant_Name,
        @sup  := IF(Supervceing IS NULL, @sup,  Supervceing)               AS new_Supervceing
    FROM Zone_3_November_Attendance
    JOIN (SELECT @rn := 0,
                 @pid := NULL,
                 @pnam := NULL,
                 @sup := NULL) vars
    ORDER BY Sl_No
) f ON t.Sl_No = f.Sl_No
SET
    t.Sl_No       = f.new_Sl_No,
    t.Plant_Id    = f.new_Plant_Id,
    t.Plant_Name  = f.new_Plant_Name,
    t.Supervceing = f.new_Supervceing;
SELECT *FROM Zone_3_November_Attendance;
SHOW COLUMNS FROM Zone_3_November_Attendance;
SELECT *FROM Zone_3_November_Attendance WHERE Supervceing = 'Ali Siddique';
SELECT * FROM Zone_3_November_Attendance WHERE Supervceing = 'Moulali';
CREATE TABLE ZONE_3_ATTENDANE_NOV SELECT * FROM Zone_3_November_Attendance;
ALTER TABLE ZONE_3_ATTENDANE_NOV RENAME Zone_3_November_Attendance_copy;
