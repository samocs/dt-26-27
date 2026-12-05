select
    employee_id,
    trim(first_name)                           as first_name,
    trim(last_name)                            as last_name,
    trim(first_name) || ' ' || trim(last_name) as full_name,
    birth_date
from {{ source('bronze', 'employees') }}
