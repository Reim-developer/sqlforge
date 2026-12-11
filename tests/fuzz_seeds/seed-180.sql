CREATE INDEX idx_expr ON posts (lower(title), length(body) DESC);
