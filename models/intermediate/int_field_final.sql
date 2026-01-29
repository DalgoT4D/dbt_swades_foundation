--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte4 as (

SELECT "t1"."gp_text_",
"t1"."lookup_key",
"t1"."district_text_",
"t1"."demand_id_text_",
"t1"."scheme_id_text_",
"t1"."select_block_text_",
"t1"."select_program_text_",
"t1"."date_of_verification_text_",
"t1"."field_verification_id_text_",
"t1"."select_beneficiary_name_text_",
"t2"."lookup_key" AS "lookup_key_2",
"t2"."demand_id_scheme_text_",
"t2"."beneficiary_scheme_name_text_",
"t2"."select_beneficiary_name_of_scheme_text_"
 FROM {{ref('int_field')}} t1
 LEFT JOIN {{ref('int_field_scheme')}} t2
 ON "t1"."lookup_key" = "t2"."lookup_key"
) , cte3 as (
SELECT
"gp_text_",
"demand_id_scheme_text_",
"field_verification_id_text_",
"scheme_id_text_",
"lookup_key",
"lookup_key_2",
"beneficiary_scheme_name_text_",
"select_beneficiary_name_of_scheme_text_",
"select_block_text_",
"select_program_text_",
"district_text_",
"select_beneficiary_name_text_",
"demand_id_text_",
"date_of_verification_text_",
COALESCE("demand_id_text_", "demand_id_scheme_text_", 'NA') AS "Final_Demand_ID_Field"
FROM cte4
) , cte2 as (
SELECT
"gp_text_",
"demand_id_scheme_text_",
"field_verification_id_text_",
"scheme_id_text_",
"lookup_key",
"lookup_key_2",
"beneficiary_scheme_name_text_",
"select_beneficiary_name_of_scheme_text_",
"select_block_text_",
"select_program_text_",
"district_text_",
"select_beneficiary_name_text_",
"demand_id_text_",
"date_of_verification_text_",
"Final_Demand_ID_Field",
COALESCE("select_beneficiary_name_text_", "select_beneficiary_name_of_scheme_text_", 'NA') AS "Final_Beneficiary_Name_Field"
FROM cte3
) , cte1 as (
SELECT "field_verification_id_text_", "Final_Demand_ID_Field", "Final_Beneficiary_Name_Field"
FROM cte2
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1