--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte2 as (
SELECT "demand_id_text_", "shed_verification_id_text_", "select_beneficiary_name_text_"
FROM {{ source('staging', '1_Shed_Verification_Form') }}
) , cte1 as (
SELECT "shed_verification_id_text_", "demand_id_text_" AS "Demand_ID_Shed", "select_beneficiary_name_text_" AS "Beneficiary_Name_Shed"
 FROM cte2
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1