{{ config(
    materialized='view'
) }}

with member_measure_ranked as (

    select
        source_member_id,
        measure_code,
        measurement_year,
        denominator_flag,
        numerator_flag,
        exclusion_flag,
        source_system,
        last_modified_date,

        row_number() over (
            partition by
                source_member_id,
                measure_code,
                measurement_year
            order by
                last_modified_date desc
        ) as record_rank

    from {{ ref('stg_member_measure') }}

)

select
    source_member_id,
    measure_code,
    measurement_year,
    denominator_flag,
    numerator_flag,
    exclusion_flag,
    source_system,
    last_modified_date

from member_measure_ranked

where record_rank = 1