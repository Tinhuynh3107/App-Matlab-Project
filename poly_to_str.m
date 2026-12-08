function s = poly_to_str(p)
p(abs(p)<1e-12) = 0;
k0 = find(p~=0,1); if isempty(k0), s = 'P(x) = 0'; return; end
p = p(k0:end); s = 'P(x) =';
for k = 1:numel(p)
    c = p(k); pw = numel(p)-k; if c == 0, continue; end
    if c < 0, sg = ' - '; else, sg = ' + '; end
    if k == 1 && c > 0, sg = ' '; end
    switch pw
        case 0, t = sprintf('%.6g',abs(c));
        case 1, t = sprintf('%.6g*x',abs(c));
        otherwise, t = sprintf('%.6g*x^%d',abs(c),pw);
    end
    s = [s sg t]; %#ok<AGROW>
end
end
