with source as (
        select * from {{ source('snowplow_events', 'students') }}
  ),
  renamed as (
      select
          {{ adapter.quote("student_id") }},
        {{ adapter.quote("full_name") }},
        {{ adapter.quote("address") }},
        {{ adapter.quote("phone_number") }},
        {{ adapter.quote("email") }}

      from source
  )
  select * from renamed
    