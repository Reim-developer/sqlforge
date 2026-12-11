CREATE TABLE fk2 (
    a INT,
    b INT,
    FOREIGN KEY (a, b) REFERENCES posts (id, user_id) ON UPDATE SET NULL ON DELETE SET DEFAULT,
    PRIMARY KEY (a, b)
);
