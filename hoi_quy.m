function [a,b,fh,txt,R2] = hoi_quy(x,y,loai)
% loai: 1 tuyen tinh y=a+bx | 2 ham mu y=a*x^b | 3 mu e y=a*e^(bx) | 4 logarit y=a+b*ln x
switch loai
    case 1, p = polyfit(x,y,1);         b = p(1); a = p(2);          fh = @(t) a + b*t;
            txt = sprintf('y = %.6g + %.6g*x',a,b);
    case 2, chk(x>0 & y>0); p = polyfit(log(x),log(y),1); b = p(1); a = exp(p(2)); fh = @(t) a*t.^b;
            txt = sprintf('y = %.6g * x^%.6g',a,b);
    case 3, chk(y>0);       p = polyfit(x,log(y),1);      b = p(1); a = exp(p(2)); fh = @(t) a*exp(b*t);
            txt = sprintf('y = %.6g * e^(%.6g*x)',a,b);
    case 4, chk(x>0);       p = polyfit(log(x),y,1);      b = p(1); a = p(2);      fh = @(t) a + b*log(t);
            txt = sprintf('y = %.6g + %.6g*ln(x)',a,b);
end
R2 = 1 - sum((y-fh(x)).^2)/sum((y-mean(y)).^2);
end
function chk(c), if ~all(c), error('Dữ liệu phải dương để dùng mô hình này (cần ln).'); end, end
