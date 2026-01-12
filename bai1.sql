delimiter //
create procedure get_users(
in p_user_id int
)
begin
select post_id, content, created_at
from posts
where post_id = p_user_id;
end //

call get_users(25);
drop procedure if exists get_users;
