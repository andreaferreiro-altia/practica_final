-- dimension date xenerada, unha fila por día dende 1992 ata 2030
CREATE OR REPLACE TABLE PRACTICA_FINAL.WAREHOUSE.DIM_DATE (
    DATE_ID NUMBER(8,0) PRIMARY KEY,
    FULL_DATE DATE,
    DAY NUMBER(2,0),
    MONTH NUMBER(2,0),
    MONTH_NAME VARCHAR,
    QUARTER NUMBER(1,0),
    YEAR NUMBER(4,0),
    WEEK_DAY NUMBER(1,0),
    WEEK_DAY_NAME VARCHAR,
    IS_WEEKEND BOOLEAN
) AS
WITH DIAS AS (
    SELECT DATEADD(DAY, ROW_NUMBER() OVER (ORDER BY SEQ4()) - 1, '1992-01-01'::DATE) AS D
    FROM TABLE(GENERATOR(ROWCOUNT => 14245))
)
SELECT
    TO_NUMBER(TO_CHAR(D, 'YYYYMMDD')),
    D,
    DAY(D),
    MONTH(D),
    DECODE(MONTH(D), 1,'Enero', 2,'Febrero', 3,'Marzo', 4,'Abril', 5,'Mayo', 6,'Junio',
            7,'Julio', 8,'Agosto', 9,'Septiembre', 10,'Octubre', 11,'Noviembre', 12,'Diciembre'),
    QUARTER(D),
    YEAR(D),
    DAYOFWEEKISO(D),
    DECODE(DAYOFWEEKISO(D), 1,'Lunes', 2,'Martes', 3,'Miércoles', 4,'Jueves', 5,'Viernes', 6,'Sábado', 7,'Domingo'),
    DAYOFWEEKISO(D) IN (6, 7)
FROM DIAS;
