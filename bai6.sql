delimiter //
create procedure NotifyFriendsOnNewPost (in p_user_id INT, in p_content TEXT)
begin 
	declare done int default 0;
	declare v_full_name varchar(255);
	declare friend_id int;
    
    declare friend_cursor cursor for
    select f.friend_id as fid
        from friends f
        where f.status = 'accepted' and f.user_id = p_user_id
        union
        select f.user_id as fid
        from friends f
        where f.status = 'accepted' and f.friend_id = p_user_id;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    
    select full_name into v_full_name
    from users 
    where user_id = p_user_id;
    
	insert into posts (user_id, content)
	values (p_user_id, p_content);
    
    select full_name into v_full_name
    from users 
    where user_id = p_user_id;
    
    open friend_cursor;
		
    read_loop: loop 
		fetch friend_cursor INTO friend_id;
        
		if done then 
			leave read_loop ;
		end if;
        
        if friend_id != p_user_id then
			insert into notifications (user_id, type, content)
			values (friend_id, 'new_post', concat(v_full_name, ' đã đăng một bài viết mới'));
		end if;
	end loop ;
	close friend_cursor;
end 
// delimiter ;

call NotifyFriendsOnNewPost(1, 'Bài viết mới');

select * from notifications
where type = 'new_post';

drop procedure NotifyFriendsOnNewPost;
