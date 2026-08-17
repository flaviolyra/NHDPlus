CREATE PROCEDURE correct_4150574_nhd02_topology()
LANGUAGE 'plpgsql'
AS
$BODY$
DECLARE
  i integer;
  max_reach_id integer;
  max_node_id integer;
  new_node_id integer;
  new_reach_id integer;
  new_reach_areaid integer;
  new_reach_endpoint_id integer;
  new_reach_startpoint_geom geometry(Point);
  new_reach_endpoint_geom geometry(Point);
  reach_geom geometry(Linestring);
BEGIN
  -- calculate the top reach and node number in the database
  SELECT max(gid), greatest(max(fnode), max(tnode)) INTO STRICT max_reach_id, max_node_id FROM hydrography;
  -- set new node id
  new_node_id := max_node_id + 1;
  -- get reach 4150570 tnode and endpoint geometry, clip its last vertex and change its tnode to the new node
  SELECT geom, tnode, areaid INTO reach_geom, new_reach_endpoint_id, new_reach_areaid FROM hydrography WHERE gid = 4150570;
  new_reach_endpoint_geom := ST_EndPoint(reach_geom);
  reach_geom := ST_RemovePoint(reach_geom, ST_NPoints(reach_geom) - 1);
  UPDATE hydrography SET geom = reach_geom, tnode = new_node_id WHERE gid = 4150570;
  -- set new reach id and its startpoint to the clipped reach endpoint
  new_reach_id := max_reach_id + 1;
  new_reach_startpoint_geom := ST_EndPoint(reach_geom);
  -- clip last 4 vertices from reach 4150574
  SELECT geom INTO reach_geom geometry FROM hydrography WHERE gid = 4150574;
  FOR i IN 1..4 LOOP reach_geom := ST_RemovePoint(reach_geom, ST_NPoints(reach_geom) - 1); END LOOP;
  -- set reach's new end point to the new reach startpoint
  reach_geom := ST_SetPoint(reach_geom, -1, new_reach_startpoint_geom);
  UPDATE hydrography SET geom = reach_geom, tnode = new_node_id WHERE gid = 4150574;
  -- insert the new reach
  INSERT INTO hydrography(gid, fnode, tnode, divergence, areaid, areakm2, geom)
  VALUES (new_reach_id, new_node_id, new_reach_endpoint_id, 0, new_reach_areaid, 0.,
    ST_MakeLine(new_reach_startpoint_geom, new_reach_endpoint_geom));
END;
$BODY$;

