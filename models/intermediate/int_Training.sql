--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "lookup_key", "select_gp_text_", "program_id_text_", "training_id_text_", "select_block_text_", "select_module_text_", "training_date_text_", "select_program_text_", "select_district_text_"
FROM {{ source('staging', '1_Training_Form___ED') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1