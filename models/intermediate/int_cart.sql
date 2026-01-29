--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte2 as (
SELECT "source", "progress", "lookup_key", "select_gp_text_", "select_block_text_", "select_program_text_", "select_district_text_", "demand_cart_date_text_"
FROM {{ source('staging', '1_Demand_Cart') }}
) , cte1 as (
SELECT
"lookup_key",
"progress",
"select_block_text_",
"select_district_text_",
"select_gp_text_",
"select_program_text_",
"source",
"demand_cart_date_text_",
CASE
    WHEN "source" = 'BULK_UPLOAD' THEN 'Confirmed Demand'
    WHEN "progress" = 'Completed' THEN 'Confirmed Demand'
    ELSE 'To Be Confirm'
END AS "Demand_Status"
FROM cte2
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1
