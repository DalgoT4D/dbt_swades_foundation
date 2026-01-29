--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "lookup_key", "demand_id_final_text_", "select_beneficiary_name_text_"
FROM {{ source('staging', '3_actual_beneficiary_details') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1