CREATE TABLE information_application
(
    gid serial PRIMARY KEY,
    variable text,
    topology text,
    form text,
    accum_table text,
    nonaccum_table text,
    key_table text,
    description_name text,
    value_name text,
    method text,
    locale text
);
INSERT INTO information_application(variable, topology, form, accum_table,  nonaccum_table, key_table,
  description_name, value_name, method, locale)
VALUES
('Bacia', 'Montante', 'Mapa', NULL, NULL, NULL, NULL, NULL, 'generateWatershed', 'pt'),
('Trechos', 'Montante', 'Mapa', NULL, NULL, NULL, NULL, NULL, 'generateUpstreamReaches', 'pt'),
('Curso Principal', 'Jusante', 'Mapa', NULL, NULL, NULL, NULL, NULL, 'generateMainStreamDown', 'pt'),
('Curso Total', 'Jusante', 'Mapa', NULL, NULL, NULL, NULL, NULL, 'generateCompletePathDownstream', 'pt'),
('Watershed', 'Upstream', 'Map Layer', NULL, NULL, NULL, NULL, NULL, 'generateWatershed', 'en'),
('Reaches', 'Upstream', 'Map Layer', NULL, NULL, NULL, NULL, NULL, 'generateUpstreamReaches', 'en'),
('Main Stream', 'Downstream', 'Map Layer', NULL, NULL, NULL, NULL, NULL, 'generateMainStreamDown', 'en'),
('Complete Path', 'Downstream', 'Map Layer', NULL, NULL, NULL, NULL, NULL, 'generateCompletePathDownstream', 'en');
