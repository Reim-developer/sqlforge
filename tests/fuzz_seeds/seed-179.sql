CREATE UNIQUE INDEX idx_users_email ON users (email) WHERE email IS NOT NULL;
