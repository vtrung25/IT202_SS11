delimiter //
create procedure CalculatePostLikes(
in p_post_id int,
out total_likes int
)
begin
select count(*)
into total_likes
from likes
where post_id = p_post_id;
end //

call CalculatePostLikes(15, @total);
select @total;
drop procedure if exists CalculatePostLikes;
