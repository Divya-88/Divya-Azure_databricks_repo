-- Databricks notebook source
-- MAGIC %python
-- MAGIC gold_fact_table = "telecom_gold.fact_wide_cdr"
-- MAGIC gold_aggr_table = "telecom_gold.fact_realtime_customer_aggr"
-- MAGIC dim_tower_scd1 = "telecom_gold.dim_towers_gold_scd1"
-- MAGIC dim_device_scd1 = "telecom_gold.dim_device_gold_scd1"
-- MAGIC dim_tower_scd2 = "telecom_gold.dim_towers_gold_scd2"
-- MAGIC dim_device_scd2 = "telecom_gold.dim_device_gold_scd2"
-- MAGIC display(spark.read.table(gold_fact_table))
-- MAGIC display(spark.read.table(gold_aggr_table))

-- COMMAND ----------

select * from telecom_bronze.bronze_dim_tower

-- COMMAND ----------

select * from telecom_silver.dim_tower_silver1

-- COMMAND ----------

select * from telecom_gold.dim_tower_gold_scd1

-- COMMAND ----------

select * from telecom_gold.dim_tower_gold_scd2

-- COMMAND ----------

drop table telecom_bronze.bronze_dim_tower;
drop table telecom_silver.silver_dim_tower;
drop table telecom_gold.dim_tower_gold_scd1;
drop table telecom_gold.dim_tower_gold_scd2;
