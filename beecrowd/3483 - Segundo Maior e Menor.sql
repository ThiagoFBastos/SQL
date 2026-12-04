with second_largest as (
    select city_name, population
    from cities
    order by population desc
    limit 1 offset 1
), second_smallest as (
    select city_name, population
    from cities
    order by population
    limit 1 offset 1
)

select *
from second_largest
union all
select *
from second_smallest;