-- táboa nova cos cambios de moeda respecto ao dólar
CREATE OR REPLACE TABLE PRACTICA_FINAL.RAW.CURRENCY (
    CU_CURRENCY_CODE VARCHAR(3),
    CU_NAME VARCHAR,
    CU_USD_RATIO NUMBER(18,6),
    CU_RATE_DATE DATE
);

INSERT INTO PRACTICA_FINAL.RAW.CURRENCY (CU_CURRENCY_CODE, CU_NAME, CU_USD_RATIO, CU_RATE_DATE) VALUES
    ('USD', 'Dólar estadounidense', 1, '2026-12-10'),
    ('DZD', 'Dinar argelino', 138.423, '2026-12-10'),
    ('ARS', 'Peso argentino', 1624.4851, '2026-12-10'),
    ('BRL', 'Real brasileño', 5.6782, '2026-12-10'),
    ('CAD', 'Dólar canadiense', 1.429, '2026-12-10'),
    ('EGP', 'Libra egipcia', 54.0105, '2026-12-10'),
    ('ETB', 'Birr etíope', 164.1605, '2026-12-10'),
    ('EUR', 'Euro', 0.9183, '2026-12-10'),
    ('INR', 'Rupia india', 92.4981, '2026-12-10'),
    ('IDR', 'Rupia indonesia', 18371.1, '2026-12-10'),
    ('IRR', 'Rial iraní', 1374600, '2026-12-10'),
    ('IQD', 'Dinar iraquí', 1516.1493, '2026-12-10'),
    ('JPY', 'Yen japonés', 161.0908, '2026-12-10'),
    ('JOD', 'Dinar jordano', 0.709, '2026-12-10'),
    ('KES', 'Chelín keniano', 130.12, '2026-12-10'),
    ('MAD', 'Dírham marroquí', 10.1186, '2026-12-10'),
    ('MZN', 'Metical mozambiqueño', 63.875, '2026-12-10'),
    ('PEN', 'Sol peruano', 3.463, '2026-12-10'),
    ('CNY', 'Yuan chino', 6.6745, '2026-12-10'),
    ('RON', 'Leu rumano', 4.9111, '2026-12-10'),
    ('SAR', 'Riyal saudí', 3.7546, '2026-12-10'),
    ('VND', 'Dong vietnamita', 25960.5417, '2026-12-10'),
    ('RUB', 'Rublo ruso', 82.0765, '2026-12-10'),
    ('GBP', 'Libra esterlina', 0.7663, '2026-12-10');
