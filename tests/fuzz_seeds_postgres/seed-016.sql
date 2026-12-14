CREATE FUNCTION set_fn() RETURNS void LANGUAGE sql AS $$ SELECT 1 $$ SET work_mem TO '4MB' SET statement_timeout FROM CURRENT SET search_path TO DEFAULT;
