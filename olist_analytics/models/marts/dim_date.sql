with date_spine as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="'2016-01-01'",
        end_date="'2019-01-01'"
    )}}
)

select
    date_day as date_day,
    date_day::date                  as date,
    extract(year from date_day)     as year,
    extract(month from date_day)    as month,
    extract(quarter from date_day) as quarter,
    extract(dayofweek from date_day) as day_of_week,
    to_char(date_day, 'Month')      as month_name,
    to_char(date_day, 'Day')        as day_name
from date_spine