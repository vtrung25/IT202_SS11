delimiter //

create procedure calculateuseractivityscore(
    in p_user_id int,
    out activity_score int,
    out activity_level varchar(50)
)
begin
    declare post_count int;
    declare comment_count int;
    declare like_count int;

    select count(*) into post_count
    from posts
    where user_id = p_user_id;

    select count(*) into comment_count
    from comments
    where user_id = p_user_id;

    select count(*) into like_count
    from likes
    where post_id in (select post_id from posts where user_id = p_user_id);

    set activity_score = (post_count * 10) + (comment_count * 5) + (like_count * 3);

    case 
        when activity_score > 500 then
            set activity_level = 'rất tích cực';
        when activity_score between 200 and 500 then
            set activity_level = 'tích cực';
        else
            set activity_level = 'bình thường';
    end case;
end //

delimiter ;

call calculateuseractivityscore(1, @v_activity_score, @v_activity_level);

select @v_activity_score as activity_score, @v_activity_level as activity_level;

drop procedure calculateuseractivityscore;

