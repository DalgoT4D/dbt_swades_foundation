--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte3 as (

SELECT "t1"."lookup_key",
"t1"."progress",
"t1"."select_block_text_",
"t1"."select_district_text_",
"t1"."select_gp_text_",
"t1"."select_program_text_",
"t1"."source",
"t1"."Demand_Status",
"t2"."lookup_key" AS "lookup_key_2",
"t2"."demand_id_text_",
"t2"."final_beneficiary_name_text_"
 FROM {{ref('int_cart')}} t1
 INNER JOIN {{ref('int_demand_cart_beneficiary')}} t2
 ON "t1"."lookup_key" = "t2"."lookup_key"
) , cte2 as (
SELECT "final_beneficiary_name_text_", "Demand_Status", "demand_id_text_"
FROM cte3
) , cte1 as (
SELECT "final_beneficiary_name_text_", "Demand_Status", "demand_id_text_" AS "Demand_ID_Cart"
 FROM cte2
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1