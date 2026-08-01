{{ config(
    materialized = 'view'
) }}

select
    member_key,
    measure_key,
    source_member_id,
    source_system,
    measure_code,
    measurement_year,
    denominator_flag,
    numerator_flag,
    exclusion_flag,
    last_modified_date

from {{ ref('fct_member_measure') }}

where numerator_flag = true
  and denominator_flag = false