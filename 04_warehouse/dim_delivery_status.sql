-- dimensión estado de entrega, cos valores do enunciado
CREATE OR REPLACE TABLE PRACTICA_FINAL.WAREHOUSE.DIM_DELIVERY_STATUS (
    DELIVERY_STATUS_ID NUMBER(1,0) PRIMARY KEY,
    DELIVERY_STATUS VARCHAR,
    DESCRIPTION VARCHAR
);

INSERT INTO PRACTICA_FINAL.WAREHOUSE.DIM_DELIVERY_STATUS VALUES
    (0, 'Fuera de plazo', 'El pedido se ha entregado con un retraso mayor a 10 días'),
    (1, 'En plazo', 'El pedido se ha entregado como muy tarde en la fecha estimada (COMMITDATE)'),
    (2, 'Entrega tardía', 'El pedido se ha entregado como muy tarde 10 días después de la fecha estimada');
