CREATE TABLE posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    body TEXT,
    CONSTRAINT posts_title_len CHECK (length(title) > 0),
    UNIQUE (user_id, title)
);
