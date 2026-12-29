{% macro function1(x) %}
case when to_timestamp({{x}}) < CURRENT_TIMESTAMP then 'Past'
else 'Futute'
end 
{% endmacro %}

{% macro weekday_function(x) %}
    case 
        when dayname(to_timestamp({{x}})) in ('Sat', 'Sun') then 'WeekEnd'
        else 'BusinessDay'
    end
{% endmacro %}


{% macro season_function(x) %}
    case 
        when month(date(to_timestamp({{x}}))) in (12,1,2) then 'Winter'
        when month(date(to_timestamp({{x}}))) in (3,4,5) then 'Spring'
        when month(date(to_timestamp({{x}}))) in (6,7,8) then 'Summer'
        else 'Autum'
    end
{% endmacro %}