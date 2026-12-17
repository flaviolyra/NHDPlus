CREATE PROCEDURE gen_nhd_oriented_coastal_lines()
-- Creates oriented_coastal_lines from flowline_vaa
LANGUAGE 'plpgsql'
AS $BODY$
BEGIN
CREATE TABLE oriented_coastal_lines
(
    gid serial PRIMARY KEY,
    linename text,
    geom geometry(LineString)
);
INSERT INTO oriented_coastal_lines (geom)
SELECT (ST_Dump(ST_LineMerge(ST_CollectionExtract(ST_Collect
  (ARRAY (SELECT geom FROM flowline_vaa  WHERE "ftype" = 'Coastline')))))).geom AS geom;
CREATE INDEX ON oriented_coastal_lines USING gist(geom);
END;
$BODY$;
	
