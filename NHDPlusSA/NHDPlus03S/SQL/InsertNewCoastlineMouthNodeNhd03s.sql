INSERT INTO mouth_nodes(node, reachid, geom)
SELECT tnode, gid, ST_EndPoint(geom) FROM hydrography WHERE gid = 14353046;
