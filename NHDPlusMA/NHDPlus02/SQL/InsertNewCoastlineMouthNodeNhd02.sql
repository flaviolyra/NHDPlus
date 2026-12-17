-- Insert into mouth_nodes table the one corresponding to Gardiners Island only value added reach  
INSERT INTO mouth_nodes(node, reachid, geom)
SELECT tnode, gid, ST_EndPoint(geom) FROM hydrography WHERE gid = 9495148;
