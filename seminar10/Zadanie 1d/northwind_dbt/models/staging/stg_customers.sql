select
    customer_id,
    trim(customer_name)                            as customer_name,
    trim(contact_name)                             as contact_name,
    trim(address)                                  as address,
    trim(city)                                     as city,
    coalesce(nullif(trim(postal_code), ''), 'N/A') as postal_code,
    trim(country)                                  as country
from {{ source('bronze', 'customers') }}
