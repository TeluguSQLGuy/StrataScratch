-- Problem URL 

https://platform.stratascratch.com/coding/9842-find-all-workers-whose-first-name-contains-6-letters-and-also-ends-with-the-letter-h

-- Create Table

CREATE TABLE WORKER (
    WORKER_ID NUMBER PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    LAST_NAME VARCHAR2(50),
    SALARY NUMBER(10),
    DEPARTMENT VARCHAR2(50),
    JOINING_DATE DATE
);

-- Insert Into Table

INSERT ALL
    INTO WORKER VALUES (1, 'Monika', 'Arora', 100000, 'HR', DATE '2014-02-20')
    INTO WORKER VALUES (2, 'Niharika', 'Verma', 80000, 'Admin', DATE '2014-06-11')
    INTO WORKER VALUES (3, 'Vishal', 'Singhal', 300000, 'HR', DATE '2014-02-20')
    INTO WORKER VALUES (4, 'Amitah', 'Singh', 500000, 'Admin', DATE '2014-02-20')
    INTO WORKER VALUES (5, 'Vivek', 'Bhati', 500000, 'Admin', DATE '2014-06-11')
    INTO WORKER VALUES (6, 'Vipul', 'Diwan', 200000, 'Account', DATE '2014-06-11')
    INTO WORKER VALUES (7, 'Satish', 'Kumar', 75000, 'Account', DATE '2014-01-20')
    INTO WORKER VALUES (8, 'Geetika', 'Chauhan', 90000, 'Admin', DATE '2014-04-11')
    INTO WORKER VALUES (9, 'Agepi', 'Argon', 90000, 'Admin', DATE '2015-04-10')
    INTO WORKER VALUES (10, 'Moe', 'Acharya', 65000, 'HR', DATE '2015-04-11')
    INTO WORKER VALUES (11, 'Nayah', 'Laghari', 75000, 'Account', DATE '2014-03-20')
    INTO WORKER VALUES (12, 'Jai', 'Patel', 85000, 'HR', DATE '2014-03-21')
    INTO WORKER VALUES (13, 'Jura', 'Jomun', 980000, 'HR', DATE '2013-05-20')
SELECT 1 FROM DUAL;

COMMIT;

-- Verify data

SELECT *
FROM WORKER
ORDER BY WORKER_ID;

-- Solution 1

SELECT *
FROM WORKER
WHERE LENGTH(FIRST_NAME) = 6
AND LOWER(SUBSTR(FIRST_NAME, -1)) = 'h';

-- Solution 2

SELECT *
FROM WORKER
WHERE LENGTH(FIRST_NAME) = 6
AND FIRST_NAME LIKE '_____h';
