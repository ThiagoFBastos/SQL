select L.queue as "queue", L.id as "left", R.id as "right"
from chairs L inner join chairs R on L.queue = R.queue and L.id + 1 = R.id
where L.available and R.available;