function p = noi_suy_lagrange(x,y)
n = numel(x); p = 0;
for i = 1:n
    others = x([1:i-1, i+1:n]);
    p = padd(p, y(i)*poly(others)/prod(x(i)-others));
end
end
