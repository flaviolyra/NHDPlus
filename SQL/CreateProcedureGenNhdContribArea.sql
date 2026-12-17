CREATE PROCEDURE gen_nhd_contrib_area()
-- Creates contrib_area - projected - ESPG 5070 - from catchment - creates index on geom
LANGUAGE 'plpgsql'
AS $BODY$
BEGIN
CREATE TABLE contrib_area (
  gid serial PRIMARY KEY,
  gridcode integer,
  part integer,
  geom geometry(Polygon)
);
INSERT INTO contrib_area(gridcode, part, geom)
SELECT gridcode, (ST_Dump(geom)).path[1], ST_Transform((ST_Dump(geom)).geom, 5070)
FROM catchment;
CREATE INDEX ON contrib_area USING gist(geom);
END;
$BODY$;

