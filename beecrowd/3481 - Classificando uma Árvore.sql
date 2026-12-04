with relationships as (
    select P.node_id as "child",
           (select count(*)
            from nodes Q
            where Q.pointer = P.node_id
           ) as "in_degree"
    from nodes P
    group by P.node_id
), children as (
    select P.node_id as "parent", 
           count(P.pointer) as "out_degree"
    from nodes P
    group by P.node_id
)

select C.parent as "node_id",
       case 
            when R.in_degree = 0 then 'ROOT'
            when C.out_degree = 0 then 'LEAF'
            else 'INNER'
       end as "type"

from children C inner join relationships R on C.parent = R.child
order by C.parent;
        