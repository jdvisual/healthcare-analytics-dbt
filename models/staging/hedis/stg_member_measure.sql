select
    source_member_measure_id,
    source_member_id,
    measure_code,
    measurement_year,
    denominator_flag,
    numerator_flag,
    exclusion_flag,
    source_system,
    last_modified_date
from {{ source('raw', 'member_measure') }}

