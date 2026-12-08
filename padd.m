function r = padd(a,b)
% cong 2 da thuc (he so giam dan)
r = [zeros(1,max(0,numel(b)-numel(a))) a] + [zeros(1,max(0,numel(a)-numel(b))) b];
end
