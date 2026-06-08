function y = upperFirst(x)

y = join(cellfun(@(x) [upper(x(1)) x(2:end)], split(lower(x)), ...
    'UniformOutput', false));
y = y{1};