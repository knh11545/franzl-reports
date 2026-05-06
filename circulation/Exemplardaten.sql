--franzl:function get_exemplardaten

DROP FUNCTION IF EXISTS get_exemplardaten;

CREATE FUNCTION get_exemplardaten(
    param_katkey       INTEGER DEFAULT 0,
    param_signatur     TEXT DEFAULT '',
    param_mediennummer TEXT DEFAULT ''
)
RETURNS TABLE (
    Signatur          TEXT,
    Mediennummer      TEXT,
    Katkey            INTEGER,
    Zweigstelle       TEXT,
    Benutzergruppe    INTEGER    
)
AS 
$$
SELECT  
    db.d01ort     :: TEXT         AS Signatur,
    db.d01gsi     :: TEXT         AS Mediennummer,
    db.d01mcopyno :: INTEGER      AS Katkey,
    zw.d50bezeich :: TEXT         AS Zweigstelle,
    db.d01bg      :: INTEGER      AS Benutzergruppe
FROM
    franzl.d01buch  AS db
    LEFT JOIN franzl.d50zweig AS zw ON zw.d50zweig::INTEGER = db.d01zweig::INTEGER
WHERE 
    (param_katkey = 0        OR db.d01mcopyno = param_katkey) AND
    (param_signatur = ''     OR db.d01ort LIKE param_signatur) AND
    (param_mediennummer = '' OR db.d01gsi = param_mediennummer)
$$
LANGUAGE SQL
STABLE
PARALLEL SAFE;
