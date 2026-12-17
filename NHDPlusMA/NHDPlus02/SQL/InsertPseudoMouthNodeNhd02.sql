-- Insert into ordered_mouth_nodes the one corresponding to Lake Champlain outlet on the Canadian border
INSERT INTO ordered_mouth_nodes (node, reachid, coastline_id, coastline, coast_system, point_locate, coast_segment)
VALUES (200130475, 25020678, 0, 'Canadian Border', 'Saint Lawrence River', 0., 0);
UPDATE ordered_mouth_nodes SET geom = a.geom FROM
(SELECT ST_EndPoint(geom) AS geom FROM hydrography WHERE gid = 25020678) AS a;
