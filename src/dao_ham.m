function [d,note] = dao_ham(F,x,h,pp,bac)
% pp: 'Xấp xỉ tiến' | 'Xấp xỉ lùi' | 'Xấp xỉ trung tâm'; bac: 1 -> O(h), 2 -> O(h^2)
note = '';
switch pp
    case 'Xấp xỉ tiến'
        if bac == 1, d = (F(x+h)-F(x))/h;
        else,        d = (-3*F(x)+4*F(x+h)-F(x+2*h))/(2*h); end
    case 'Xấp xỉ lùi'
        if bac == 1, d = (F(x)-F(x-h))/h;
        else,        d = (3*F(x)-4*F(x-h)+F(x-2*h))/(2*h); end
    otherwise
        d = (F(x+h)-F(x-h))/(2*h);
        note = '(trung tâm luôn có sai số O(h^2))';
end
end
