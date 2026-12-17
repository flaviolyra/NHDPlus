CREATE TABLE coastal_lines_names_direction (gid integer PRIMARY KEY, name text, direction boolean);
INSERT INTO coastal_lines_names_direction VALUES
(1, 'Continental Atlantic', False),
(2, 'Big Pine Key', True),
(3, 'Longboat Key', True);
UPDATE oriented_coastal_lines SET linename = name FROM coastal_lines_names_direction AS nd WHERE oriented_coastal_lines.gid = nd.gid;
UPDATE oriented_coastal_lines SET geom = ST_Reverse(geom) FROM coastal_lines_names_direction AS nd
WHERE oriented_coastal_lines.gid = nd.gid AND NOT nd.direction;
DROP TABLE coastal_lines_names_direction;
