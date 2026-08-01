{{ config(
    materialized = 'table'
) }}

with measures as (

    select
        measure_code,
        measurement_year,
        last_modified_date

    from {{ ref('int_member_measure_latest') }}

),

final as (

    select
        md5(
            coalesce(measure_code, '') || '|' ||
            coalesce(measurement_year::varchar, '')
        ) as measure_key,

        measure_code,
        measurement_year,
        max(last_modified_date) as last_modified_date

    from measures

    group by
        measure_code,
        measurement_year

)

select *
from final