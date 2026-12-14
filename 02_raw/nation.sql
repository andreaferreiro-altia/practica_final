-- copia de nation na que se engaden dúas columnas coa zona horaria e a moeda
CREATE OR REPLACE TABLE PRACTICA_FINAL.RAW.NATION AS
SELECT * FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.NATION;

ALTER TABLE PRACTICA_FINAL.RAW.NATION ADD COLUMN N_TIMEZONE VARCHAR, N_CURRENCY_CODE VARCHAR(3);

UPDATE PRACTICA_FINAL.RAW.NATION N
   SET N_TIMEZONE = V.TZ,
       N_CURRENCY_CODE = V.CUR
  FROM (VALUES
        ( 0, 'Africa/Algiers', 'DZD'),
        ( 1, 'America/Argentina/Buenos_Aires', 'ARS'),
        ( 2, 'America/Sao_Paulo', 'BRL'),
        ( 3, 'America/Toronto', 'CAD'),
        ( 4, 'Africa/Cairo', 'EGP'),
        ( 5, 'Africa/Addis_Ababa', 'ETB'),
        ( 6, 'Europe/Paris', 'EUR'),
        ( 7, 'Europe/Berlin', 'EUR'),
        ( 8, 'Asia/Kolkata', 'INR'),
        ( 9, 'Asia/Jakarta', 'IDR'),
        (10, 'Asia/Tehran', 'IRR'),
        (11, 'Asia/Baghdad', 'IQD'),
        (12, 'Asia/Tokyo', 'JPY'),
        (13, 'Asia/Amman', 'JOD'),
        (14, 'Africa/Nairobi', 'KES'),
        (15, 'Africa/Casablanca', 'MAD'),
        (16, 'Africa/Maputo', 'MZN'),
        (17, 'America/Lima', 'PEN'),
        (18, 'Asia/Shanghai', 'CNY'),
        (19, 'Europe/Bucharest', 'RON'),
        (20, 'Asia/Riyadh', 'SAR'),
        (21, 'Asia/Ho_Chi_Minh', 'VND'),
        (22, 'Europe/Moscow', 'RUB'),
        (23, 'Europe/London', 'GBP'),
        (24, 'America/New_York', 'USD')
       ) AS V (NATIONKEY, TZ, CUR)
 WHERE N.N_NATIONKEY = V.NATIONKEY;
