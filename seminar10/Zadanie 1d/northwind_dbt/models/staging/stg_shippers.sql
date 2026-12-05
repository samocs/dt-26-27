select
    shipper_id,
    trim(shipper_name) as shipper_name,
    trim(phone)        as phone
from {{ source('bronze', 'shippers') }}
