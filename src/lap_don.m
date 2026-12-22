function [x,n] = lap_don(f,a,b,tol)
% Lap don x = g(x), g(x) = x - f(x)/m, m = f'(x0) (xap xi so) de dam bao hoi tu
x0 = (a+b)/2; h = 1e-6;
m = (f(x0+h)-f(x0-h))/(2*h);
if m == 0, error('f''(x0)=0, không chọn được hàm lặp.'); end
g = @(t) t - f(t)/m;
x = x0;
for n = 1:1000
    xn = g(x);
    if abs(xn-x) < tol, x = xn; return; end
    x = xn;
end
error('Phương pháp lặp không hội tụ.');
end
