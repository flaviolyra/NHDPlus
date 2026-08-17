CREATE TABLE coastal_lines_names_direction (gid integer PRIMARY KEY, name text, direction boolean);
INSERT INTO coastal_lines_names_direction VALUES
(1, 'Continental Atlantic', False),
(3, 'Bogue Banks', False),
(4, 'Core Banks', False),
(5, 'Okracoke Island', False),
(6, 'Roanoke Island', True),
(7, 'Hatteras Island', False);
UPDATE oriented_coastal_lines SET linename = name FROM coastal_lines_names_direction AS nd WHERE oriented_coastal_lines.gid = nd.gid;
UPDATE oriented_coastal_lines SET geom = ST_Reverse(geom) FROM coastal_lines_names_direction AS nd
WHERE oriented_coastal_lines.gid = nd.gid AND NOT nd.direction;
DROP TABLE coastal_lines_names_direction;
