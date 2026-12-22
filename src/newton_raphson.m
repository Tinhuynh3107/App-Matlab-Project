function [x,n] = newton_raphson(f,x0,tol)
x = x0;
for n = 1:200
    h = 1e-6*max(1,abs(x));
    d = (f(x+h)-f(x-h))/(2*h);
    if d == 0, error('Đạo hàm bằng 0, Newton thất bại.'); end
    xn = x - f(x)/d;
    if abs(xn-x) < tol, x = xn; return; end
    x = xn;
end
error('Newton không hội tụ.');
end
