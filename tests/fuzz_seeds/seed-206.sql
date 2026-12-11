DELETE FROM people WHERE id IN (SELECT user_id FROM posts);
