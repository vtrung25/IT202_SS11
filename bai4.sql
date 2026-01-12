delimiter //
create procedure CreatePostWithValidation (IN p_user_id INT, IN p_content TEXT, OUT result_message VARCHAR(255))
begin 
	if CHAR_LENGTH(p_content) < 5 then 
		set result_message = 'Nội dung quá ngắn';
	else
		insert into posts (user_id, content)
		values (p_user_id, p_content);
        set result_message = 'Thêm bài viết thành công';
	end if;
end
// delimiter ;

call CreatePostWithValidation(1, 'hêm', @result_message);

select @result_message;

drop procedure CreatePostWithValidation;