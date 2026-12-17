CREATE PROCEDURE update_areaid_nhd_hydrography()
-- update hydrography areaid with the corresponding, according to featureidgridcode table, largest single contributing area  
LANGUAGE 'plpgsql'
AS
$BODY$
BEGIN
UPDATE hydrography SET areaid = c.gid FROM
(SELECT gid, featureid, gridcode FROM
(SELECT gid, featureid, gridcode, rank()
OVER (PARTITION BY gridcode ORDER BY area DESC)
FROM
(SELECT c.gid, featureid, c.gridcode, ST_area(geom) AS area FROM
contrib_area AS c INNER JOIN featureidgridcode as f ON c.gridcode = f.gridcode) AS a) AS b
WHERE rank = 1)  AS c
WHERE hydrography.gid = c.featureid;
END;
$BODY$;

