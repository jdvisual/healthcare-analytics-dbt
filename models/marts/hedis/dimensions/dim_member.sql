 {{ config(
    materialized = 'table'
) }}

with member_records as (

    select
        source_member_id,
        source_system,
        last_modified_date

    from {{ ref('int_member_measure_latest') }}

),

final as (

    select
        md5(
            coalesce(source_system, '') || '|' ||
            coalesce(source_member_id::varchar, '')
        ) as member_key,

        source_member_id,
        source_system,
        max(last_modified_date) as last_modified_date

    from member_records

    group by
        source_member_id,
        source_system

)

select *
from final