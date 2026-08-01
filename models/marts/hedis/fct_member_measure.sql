 {{ config(
    materialized = 'table'
) }}

with member_measure as (

    select
        source_member_id,
        source_system,
        measure_code,
        measurement_year,
        denominator_flag,
        numerator_flag,
        exclusion_flag,
        last_modified_date
    from {{ ref('int_member_measure_latest') }}

),

final as (

    select
        dm.member_key,
        dme.measure_key,
        mm.source_member_id,
        mm.source_system,
        mm.measure_code,
        mm.measurement_year,
        mm.denominator_flag,
        mm.numerator_flag,
        mm.exclusion_flag,
        mm.last_modified_date
    from member_measure mm

    left join {{ ref('dim_member') }} dm
        on mm.source_member_id = dm.source_member_id
       and mm.source_system = dm.source_system

    left join {{ ref('dim_measure') }} dme
        on mm.measure_code = dme.measure_code
       and mm.measurement_year = dme.measurement_year

)

select *
from final