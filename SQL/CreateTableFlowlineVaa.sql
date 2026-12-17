CREATE TABLE flowline_vaa AS
SELECT f.comid, f.ftype, f.lengthkm, f.gnis_id, f.gnis_name, v.fromnode, v.tonode,
  v.divergence, v.areasqkm, ST_Transform(ST_Force2D((ST_Dump(f.geom)).geom), 5070) AS geom
FROM flowline AS f INNER JOIN plusflowlinevaa AS v
ON f.comid = v.comid;

