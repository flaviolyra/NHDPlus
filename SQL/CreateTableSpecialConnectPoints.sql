CREATE TABLE special_connect_points
(
    gid serial PRIMARY KEY,
    from_line_id integer,
    from_line text,
    from_point geometry(Point),
    to_line_id integer,
    to_line text,
    to_point geometry(Point)
);

