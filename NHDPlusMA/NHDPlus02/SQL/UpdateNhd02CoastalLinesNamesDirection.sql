CREATE TABLE coastal_lines_names_direction (gid integer PRIMARY KEY, name text, direction boolean);
INSERT INTO coastal_lines_names_direction VALUES
(1, 'Continental Atlantic', False),
(2, 'Chincoteague Island', False),
(3, 'Unnamed', True),
(4, 'Rigby Island', True),
(5, 'Assateague Island', False),
(6, 'Mills Island', True),
(7, 'Morris Island', True),
(8, 'Unnamed Island', True),
(9, 'Conklin Island', False),
(10, 'Gardiners Island', False);
UPDATE oriented_coastal_lines SET linename = name FROM coastal_lines_names_direction AS nd WHERE oriented_coastal_lines.gid = nd.gid;
UPDATE oriented_coastal_lines SET geom = ST_Reverse(geom) FROM coastal_lines_names_direction AS nd
WHERE oriented_coastal_lines.gid = nd.gid AND NOT nd.direction;
DROP TABLE coastal_lines_names_direction;
