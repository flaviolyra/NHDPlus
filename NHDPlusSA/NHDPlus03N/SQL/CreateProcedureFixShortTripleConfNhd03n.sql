CREATE PROCEDURE fix_short_triple_conf_nhd_03n()
-- Fix too short triple confluence reach
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
conn_point_geom geometry(Point);
conn_point_id integer;
BEGIN
SELECT fnode, ST_StartPoint(geom) INTO conn_point_id, conn_point_geom FROM hydrography WHERE gid = 22720781;
UPDATE hydrography SET fnode = conn_point_id, geom = ST_SetPoint(geom, 0, conn_point_geom) WHERE gid = 22720787;
DELETE FROM hydrography WHERE gid = 22720781;
END;
$BODY$;

