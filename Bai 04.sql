use social_trigger_demo;
create table if not exists post_history (
    history_id int auto_increment primary key,
    post_id int,
    old_content text,
    new_content text,
    changed_at datetime,
    changed_by_user_id int,
    foreign key (post_id) references posts(post_id)
        on delete cascade
) engine=InnoDB;

drop trigger if exists trg_before_update_post;
drop trigger if exists trg_after_delete_post;

delimiter $$

create trigger trg_before_update_post
before update on posts
for each row
begin
if old.content <> new.content then
insert into post_history (
	post_id,
	old_content,
	new_content,
	changed_at,
	changed_by_user_id
)
values (
	old.post_id,
	old.content,
	new.content,
	now(),
	old.user_id 
);
end if;
end $$
create trigger trg_after_delete_post
after delete on posts
for each row
begin
end $$

delimiter ;

select post_id, content from posts;

update posts
set content = 'Noi dung moi da duoc chinh sua'
where post_id = 1;

update posts
set content = 'Cap nhat bai viet lan 2'
where post_id = 1;

select * from post_history
order by changed_at desc;
insert into likes (user_id, post_id) values (2, 1);
select post_id, like_count from posts where post_id = 1;

delete from likes where user_id = 2 and post_id = 1;
select post_id, like_count from posts where post_id = 1;
