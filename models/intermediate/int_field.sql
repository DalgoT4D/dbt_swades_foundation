--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "gp_text_", "lookup_key", "district_text_", "demand_id_text_", "scheme_id_text_", "select_block_text_", "select_program_text_", "date_of_verification_text_", "field_verification_id_text_", "select_beneficiary_name_text_"
FROM {{ source('staging', '1_Field_Verification_Form') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1