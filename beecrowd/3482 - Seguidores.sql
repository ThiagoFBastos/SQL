select u1.user_name as "u1_name", u2.user_name as "u2_name"
from users u1 inner join followers f on u1.user_id = f.user_id_fk
inner join users u2 on u2.user_id = f.following_user_id_fk
where u1.posts < u2.posts
order by u1.user_id;