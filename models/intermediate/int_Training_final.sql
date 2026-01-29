--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte3 as (

SELECT "t1"."lookup_key",
"t1"."demand_id_final_text_",
"t1"."select_beneficiary_name_text_",
"t2"."lookup_key" AS "lookup_key_2",
"t2"."select_gp_text_",
"t2"."program_id_text_",
"t2"."training_id_text_",
"t2"."select_block_text_",
"t2"."select_module_text_",
"t2"."training_date_text_",
"t2"."select_program_text_",
"t2"."select_district_text_"
 FROM {{ref('int_Training_beneficiary')}} t1
 INNER JOIN {{ref('int_Training')}} t2
 ON "t1"."lookup_key" = "t2"."lookup_key"
) , cte2 as (
SELECT "training_date_text_", "select_district_text_", "program_id_text_", "lookup_key_2", "lookup_key", "training_id_text_", "select_gp_text_", "select_block_text_", "select_program_text_", "select_module_text_", "demand_id_final_text_" AS "Demand_ID_Training", "select_beneficiary_name_text_" AS "Beneficiary_Name_training"
 FROM cte3
) , cte1 as (
SELECT "training_date_text_", "training_id_text_", "Demand_ID_Training", "Beneficiary_Name_training"
FROM cte2
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1