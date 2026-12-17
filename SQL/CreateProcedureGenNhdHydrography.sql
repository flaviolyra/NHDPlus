CREATE PROCEDURE gen_nhd_hydrography()
-- Creates hydrography - projected - ESPG 5070 - from flowline and plusflowlinevaa - creates index on geom
LANGUAGE 'plpgsql'
AS $BODY$
BEGIN
  CREATE TABLE hydrography
  (
    gid integer PRIMARY KEY,
    fnode integer,
    tnode integer,
    divergence integer,
    lengthkm double precision,
    areaid integer,
    is_down_rch boolean,
    is_main_rch boolean,
    areakm2 double precision,
    areaupkm2 double precision,
    mxlengthup double precision,
    lngthtomouth double precision,
    pfcode text,
    pfcodestr text,
    rivcode text,
    rivname text,
    lngthrivmouth double precision,
    geom geometry(LineString)
  );
  INSERT INTO hydrography (gid, fnode, tnode, divergence, lengthkm, is_down_rch, is_main_rch, areakm2, rivcode, rivname, geom)
  SELECT comid, fromnode, tonode, divergence, lengthkm, False, False, areasqkm, gnis_id, gnis_name, geom
  FROM flowline_vaa
  WHERE divergence < 9;
  CREATE INDEX ON hydrography USING gist(geom);
  CREATE INDEX ON hydrography USING btree(tnode);
  CREATE INDEX ON hydrography USING btree(fnode);
END;
$BODY$;

