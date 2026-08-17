INSERT INTO mouth_nodes (node, reachid)
VALUES
(250064124, 10466473);
UPDATE mouth_nodes SET geom = ST_EndPoint(h.geom)
FROM hydrography AS h WHERE h.gid = 10466473;
