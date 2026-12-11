UPDATE posts SET title = 'x' FROM people WHERE posts.user_id = people.id AND people.age > 30;
