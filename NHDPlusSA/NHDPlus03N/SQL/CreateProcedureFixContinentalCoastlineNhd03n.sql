CREATE PROCEDURE fix_continental_coastline_nhd_03n()
-- Fix disconnection continental coastline
LANGUAGE 'plpgsql'
AS $BODY$
DECLARE
conn_point geometry(Point);
line_1 geometry(LineString);
line_2 geometry(Linestring);
BEGIN
SELECT geom INTO line_1 FROM oriented_coastal_lines WHERE gid = 1;
SELECT geom INTO line_2 FROM oriented_coastal_lines WHERE gid = 2;
conn_point := ST_EndPoint(line_1);
line_2 := ST_SetPoint(line_2, 0, conn_point);
INSERT INTO oriented_coastal_lines (geom)
VALUES (ST_LineMerge(ST_Collect(line_1, Line_2)));
END;
$BODY$;

