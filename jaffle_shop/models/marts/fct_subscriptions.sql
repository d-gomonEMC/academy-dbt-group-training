select

    subscription_id,
    location,
    country_code,
    case when country_code = 'DE' then 'Germany'
    price

from my_table