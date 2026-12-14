PRÁCTICA FINAL SNOWFLAKE - Almacén de datos de ventas sobre TPC-H (TPCH_SF1)
--------------------------------------------------------------------------------

Base de datos: PRACTICA_FINAL
Warehouse: WH_PRACTICA (XSMALL, AUTO_SUSPEND 60s)

Capas:
- RAW        Táboas. Copia de TPCH_SF1 + táboas novas STORE, PROMOTION e CURRENCY
             e columnas engadidas (hora do pedido, tenda, zona horaria, moeda)
- STAGING    Vistas de limpeza sobre RAW + streams sobre esas vistas
- WAREHOUSE  Modelo dimensional en copo de neve, cargado de forma incremental con 
             MERGE e triggered tasks
- ANALYTICS  Vistas de análise

--------------------------------------------------------------------------------
 ORDE DE EXECUCIÓN
--------------------------------------------------------------------------------

USE ROLE ACCOUNTADMIN;

1) 01_setup/
     wh_practica.sql
     db_practica_final.sql
     schema_raw.sql
     schema_staging.sql
     schema_warehouse.sql
     schema_analytics.sql

USE WAREHOUSE WH_PRACTICA;

2) 02_raw/
     region.sql, nation.sql, customer.sql, supplier.sql, part.sql, partsupp.sql,
     orders.sql, lineitem.sql, store.sql, promotion.sql, currency.sql
     
     stored_procedures/sp_insert_test_order.sql
   Comprobación: 02_raw/table_tests/test_raw_tables.sql

3) 03_staging/
     stg_region.sql, stg_nation.sql, stg_currency.sql, stg_store.sql,
     stg_promotion.sql, stg_customer.sql, stg_supplier.sql, stg_part.sql,
     
     stg_orders.sql, stg_lineitem.sql
     
     stg_order_line.sql
     synchronization/str_stg_*.sql (os 8 streams)
   Comprobación: 03_staging/table_tests/test_staging_views.sql

4) 04_warehouse/
     dim_currency.sql, dim_nation.sql, dim_store.sql, dim_client.sql,
     dim_supplier.sql, dim_product.sql, dim_promotion.sql,
     dim_date.sql, dim_time.sql, dim_delivery_status.sql,
     fact_lineitem.sql
     stored_procedures/sp_load_*.sql   (os 8 procedementos)
     synchronization/tsk_load_*.sql    (as 8 tasks)

5) Carga inicial
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_CURRENCY();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_NATION();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_STORE();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_PROMOTION();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_CLIENT();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_SUPPLIER();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_DIM_PRODUCT();
     CALL PRACTICA_FINAL.WAREHOUSE.SP_LOAD_FACT_LINEITEM();
   (Alternativa: executar resume_tasks.sql)
   Comprobación: 04_warehouse/table_tests/test_warehouse_load.sql

6) 05_analytics/views/
     vw_sales_line_detail.sql
     vw_sales_by_store_year_local_currency.sql
     vw_delivery_performance_by_store_year.sql
     vw_sales_by_promotion.sql
   Consultas de ejemplo: 05_analytics/queries/

7) Carga incremental
     resume_tasks.sql                                      (activa as 8 tasks)
     04_warehouse/table_tests/test_incremental_load.sql

8) suspend_tasks.sql
 