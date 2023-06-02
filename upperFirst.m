function y = upperFirst(x)

x = split(x);
for m = 1:length(x)
    x{m}(1) = upper(x{m}(1));
end
y = join(x);
y = y{1};