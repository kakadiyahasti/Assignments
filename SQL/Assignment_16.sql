/*Create `member_contacts` in `gym_membership_db` with member_id, full_name and member_code, and insert 12 deliberately 
messy rows in `gym_strings.sql`, such as full_name ' rEKHA patel ' and member_code ' gym-ahd-0007', with mixed case, 
extra spaces and some codes using '_' instead of '-'. Use invented names only and no real phone numbers.*/

CREATE DATABASE IF NOT EXISTS gym_membership_db;
USE gym_membership_db;

CREATE TABLE IF NOT EXISTS member_contacts (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    member_code VARCHAR(50)
);

INSERT INTO member_contacts
(member_id, full_name, member_code)
VALUES
(1, ' rEKHA patel ',       ' gym-ahd-0007 '),
(2, '  aMIT shah',         'gym_ahd_0012'),
(3, 'PRIYA mehta  ',       ' Gym-Ahd-0025'),
(4, '  roHAN desai ',      ' gym_srt_0031 '),
(5, 'nEHA joshi',          'GYM-SRT-0044'),
(6, '  kABIR modi  ',      'gym_vad_0056'),
(7, 'DIYA trivedi ',       ' Gym-VAD-0063 '),
(8, '  aARAV patel',       'gym_rjt_0078'),
(9, 'KIARA shah  ',        'GYM-RJT-0082'),
(10, '  vIHAAN mehta ',    ' gym_mum_0091 '),
(11, 'ANAYA desai',        'Gym-Mum-0105'),
(12, '  dEV joshi  ',      'gym_ahd_0118');

/*Write a query in `gym_strings.sql` that returns member_id and `clean_name` built with CONCAT, UPPER, LOWER, LEFT, SUBSTR 
and TRIM, so the first letter is capital and the rest lower case, with no spaces at either end. Check that 
' rEKHA patel ' becomes 'Rekha patel'.*/

SELECT
    member_id,
    CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2))
    ) AS clean_name
FROM member_contacts;

/*Write a query that returns `clean_code` (TRIM, UPPER and REPLACE so every code reads like GYM-AHD-0007), 
then `branch_code` (the 3 middle letters using SUBSTR) and `serial_no` (the last 4 characters using RIGHT). 
Add it to `gym_strings.sql`. Every row must follow the same format.*/

WITH cleaned_codes AS (
    SELECT
        member_id,
        REPLACE(
            UPPER(TRIM(member_code)),
            '_',
            '-'
        ) AS clean_code
    FROM member_contacts
)
SELECT
    member_id,
    clean_code,
    SUBSTR(clean_code, 5, 3) AS branch_code,
    RIGHT(clean_code, 4) AS serial_no
FROM cleaned_codes;

/*Finish `gym_strings.sql` with one query returning member_id, clean_name, clean_code, and `label`, built with CONCAT 
as clean_name followed by ' (' and branch_code and ')'. Run the whole file and confirm all 12 rows show consistent 
codes and no leading or trailing spaces.*/

WITH cleaned_data AS (
    SELECT
        member_id,
        CONCAT(
            UPPER(LEFT(TRIM(full_name), 1)),
            LOWER(SUBSTR(TRIM(full_name), 2))
        ) AS clean_name,
        REPLACE(
            UPPER(TRIM(member_code)),
            '_',
            '-'
        ) AS clean_code
    FROM member_contacts
)
SELECT
    member_id,
    clean_name,
    clean_code,
    CONCAT(
        clean_name,
        ' (',
        SUBSTR(clean_code, 5, 3),
        ')'
    ) AS label
FROM cleaned_data
ORDER BY member_id;
