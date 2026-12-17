CREATE PROCEDURE gen_nhd_mouth_nodes ()
-- Create the core (node id, reach id and geom) of the mouth_nodes table, relating node and reach id, coast line id, name
-- and location on the coastline, from nodes in the hydrography table that are to node, but not from node

LANGUAGE 'plpgsql'
AS
$BODY$ 
BEGIN
-- create table mouth_nodes
CREATE TABLE mouth_nodes (
gid serial PRIMARY KEY,
node integer,
reachid integer,
coastline_id integer,
coastline character varying,
point_locate double precision,
geom geometry(Point)
);
-- insert in nouth_node 
INSERT INTO mouth_nodes (node, reachid, geom)
SELECT f.tonode, f.comid, ST_EndPoint(f.geom)
FROM flowline_vaa AS f INNER JOIN
(SELECT * FROM flowline_vaa WHERE ftype = 'Coastline') AS a
ON f.tonode = a.fromnode
WHERE f.ftype <> 'Coastline';
END;
$BODY$;

