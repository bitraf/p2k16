-- Lets the wiki look up one account at a time when somebody logs in, without
-- giving it access to the account table. Replaces /passwd.php.
--
-- SECURITY DEFINER: runs with the privileges of the function's owner, so
-- "p2k16-wiki" needs no privileges on the table itself.
CREATE FUNCTION wiki_account(wanted TEXT)
  RETURNS TABLE (username TEXT, name TEXT, email TEXT, password TEXT)
  LANGUAGE sql
  STABLE
  SECURITY DEFINER
  SET search_path = public, pg_temp
AS $$
  SELECT a.username, a.name, a.email, a.password
  FROM account a
  WHERE lower(a.username) = lower(wanted)
    AND NOT a.system
$$;

REVOKE ALL ON FUNCTION wiki_account(TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION wiki_account(TEXT) TO "p2k16-wiki";
