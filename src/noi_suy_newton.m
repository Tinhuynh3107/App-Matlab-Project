function [p,c] = noi_suy_newton(x,y)
% Tra ve he so da thuc p (giam dan) va he so sai phan chia c
n = numel(x); D = zeros(n); D(:,1) = y(:);
for j = 2:n
    for i = 1:n-j+1
        D(i,j) = (D(i+1,j-1)-D(i,j-1))/(x(i+j-1)-x(i));
    end
end
c = D(1,:); p = 0; basis = 1;
for k = 1:n
    p = padd(p,c(k)*basis);
    basis = conv(basis,[1 -x(k)]);
end
end
