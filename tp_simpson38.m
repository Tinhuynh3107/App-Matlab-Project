function I = tp_simpson38(x,y)
n = numel(x)-1;
if mod(n,3) ~= 0, error('Simpson 3/8 cần N chia hết cho 3.'); end
h = (x(end)-x(1))/n; idx = 2:n; m = mod(idx-1,3)==0;
I = 3*h/8*(y(1)+y(end)+3*sum(y(idx(~m)))+2*sum(y(idx(m))));
end
