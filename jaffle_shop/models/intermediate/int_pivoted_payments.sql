-- Set list of payment_methods at the top of the file using jinja
-- Trim whitespace in SQL compiled output
-- Use a distinct / get the unique values from the column payment_method
-- How to remove last trailing comma
{% set payment_methods = dbt_utils.get_column_values(table=ref('stg_stripe_payments'), column='payment_method') %}
select order_id,
    {% for payment_method in payment_methods -%}
        sum( case when payment_method='{{payment_method}}' then payment_amount else 0 end ) as {{payment_method}}_amount{{"," if not loop.last}}
    {% endfor -%}
        --sum(payment_amount) as total_amount
from {{ ref("stg_stripe_payments")}}
group by order_id
