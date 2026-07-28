{% test greater_or_equal_to(model, column_name, val) %}

select * 
from {{ model }}
where {{ column_name }} < {{ val }}

{% endtest %}