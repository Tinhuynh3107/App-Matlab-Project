function [x,n] = chia_doi(f,a,b,tol)
if f(a)*f(b) > 0, error('f(a) và f(b) phải trái dấu.'); end
n = 0;
while (b-a)/2 > tol && n < 1000
    c = (a+b)/2;
    if f(c) == 0, a = c; b = c; break; end
    if f(a)*f(c) < 0, b = c; else, a = c; end
    n = n + 1;
end
x = (a+b)/2;
end
