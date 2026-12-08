function I = tp_simpson13(x,y)
n = numel(x)-1;
if mod(n,2) ~= 0, error('Simpson 1/3 cần số đoạn N chẵn.'); end
h = (x(end)-x(1))/n; idx = 2:n; le = mod(idx-1,2)==1;
I = h/3*(y(1)+y(end)+4*sum(y(idx(le)))+2*sum(y(idx(~le))));
end
