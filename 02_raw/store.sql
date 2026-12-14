-- táboa nova, créanse 10 tendas tamén
CREATE OR REPLACE TABLE PRACTICA_FINAL.RAW.STORE (
    ST_STOREKEY NUMBER(38,0),
    ST_NAME VARCHAR,
    ST_NATIONKEY NUMBER(38,0)
);

INSERT INTO PRACTICA_FINAL.RAW.STORE (ST_STOREKEY, ST_NAME, ST_NATIONKEY) VALUES
    ( 1, 'Store New York', 24),
    ( 2, 'Store Toronto', 3),
    ( 3, 'Store Sao Paulo', 2),
    ( 4, 'Store London', 23),
    ( 5, 'Store Paris', 6),
    ( 6, 'Store Berlin', 7),
    ( 7, 'Store Cairo', 4),
    ( 8, 'Store Mumbai', 8),
    ( 9, 'Store Shanghai', 18),
    (10, 'Store Tokyo', 12);
