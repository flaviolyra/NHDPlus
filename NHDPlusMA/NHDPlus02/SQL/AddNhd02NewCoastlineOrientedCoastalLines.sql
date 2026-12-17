WITH a AS
(SELECT gid, ST_Transform(ST_Force2D((ST_Dump(geom)).geom), 5070)
   AS geom FROM new_coastline)
INSERT INTO oriented_coastal_lines (geom)
SELECT (ST_Dump(ST_LineMerge(ST_CollectionExtract(ST_Collect
  (ARRAY (SELECT geom FROM a)))))).geom AS geom;
