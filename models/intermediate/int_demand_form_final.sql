--DBT AUTOMATION has generated this model, please DO NOT EDIT 
--Please make sure you dont change the model name 

{{ config(materialized='table', schema='intermediate') }}
WITH cte1 as (
SELECT "unique_id", "district_text_", "demand_id_text_", "select_gp_text_", "program_id_text_", "demand_date_text_", "select_block_text_", "location_code_text_", "select_hamlet_text_", "_amla_saplings_text_", "select_program_text_", "_guava_saplings_text_", "_kokum_saplings_text_", "_lemon_saplings_text_", "_cashew_saplings_text_", "_sapota_saplings_text_", "_coconut_saplings_text_", "wfi_demanded_acres_text_", "_kesar_mango_saplings_text_", "final_beneficiary_name_text_", "mandava_demanded_acres_text_", "select_revenue_village_text_", "_alphanso_mango_saplings_text_", "_rajapuri_mango_saplings_text_", "total_requested_saplings_text_", "select_type_of_dairy_animal_text_", "demand_eligible_final_status_text_", "enter_bamboo_saplings_requested_text_", "enter_requested_number_of_street_lights_text_", "total_number_of_sites_requested_for_desilting_text_"
FROM {{ source('staging', '1_Demand_Form___VDC') }}
)
-- Final SELECT statement combining the outputs of all CTEs
SELECT *
FROM cte1