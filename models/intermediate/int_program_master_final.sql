--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "id", "status", "training", "geo_survey", "program_id", "program_name", "noc_collection", "technical_survey", "shed_verification", "field_verification"
FROM {{ source('staging', 'Program_Master') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1