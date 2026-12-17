CREATE PROCEDURE close_open_nhd_coastlines(main_coastline_id integer)
-- close all open coastlines but the main one
LANGUAGE 'plpgsql'
AS
$BODY$
DECLARE
line_id integer;
line_geom geometry(Linestring);
BEGIN
  FOR line_id, line_geom IN SELECT gid, geom FROM oriented_coastal_lines
    LOOP
    IF line_id <> main_coastline_id AND NOT ST_IsClosed(line_geom) THEN
      UPDATE oriented_coastal_lines SET geom = ST_AddPoint(geom, ST_StartPoint(geom)) WHERE gid = line_id;
    END IF;
    END LOOP;
END;
$BODY$;

