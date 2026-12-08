function PhuongPhapTinhApp
% Ung dung Phuong phap tinh - chay bang lenh: PhuongPhapTinhApp
% Cac phuong phap nam o cac file ham rieng cung thu muc.
fig = uifigure('Name','Ứng dụng Phương pháp tính','Position',[80 60 1000 620]);
g = uigridlayout(fig,[1 1],'Padding',0);
tg = uitabgroup(g);
tabNghiem(uitab(tg,'Title','Nghiệm'));
tabNoiSuy(uitab(tg,'Title','Nội suy'));
tabHoiQuy(uitab(tg,'Title','Hồi quy'));
tabDaoHam(uitab(tg,'Title','Đạo hàm'));
tabTichPhan(uitab(tg,'Title','Tích phân'));
tabGioiThieu(uitab(tg,'Title','Giới thiệu nhóm'));
end

%% ===== Tab Nghiem =====
function tabNghiem(tab)
[L,ax] = chia(tab,9);
lab(L,1,'Nhập phương trình f(x)=0'); fx = ed(L,1,'x^3 - x - 2');
lab(L,2,'Khoảng phân ly [a b]');     kh = ed(L,2,'1 2');
lab(L,3,'Sai số cho phép');          ss = ed(L,3,'1e-6');
lab(L,4,'Phương pháp');              pp = dd(L,4,{'Chia đôi','Lặp','Newton (tiếp tuyến)'});
btn(L,5,'Tính nghiệm',@tinh);
lab(L,6,'Kết quả nghiệm');          kq = ed(L,6,''); kq.Editable='off';
lab(L,7,'Số lần lặp');              sl = ed(L,7,''); sl.Editable='off';
    function tinh(~,~)
        try
            f = parse_ham(fx.Value); ab = parse_vec(kh.Value); tol = str2double(ss.Value);
            switch pp.Value
                case 'Chia đôi', [x,n] = chia_doi(f,ab(1),ab(2),tol);
                case 'Lặp',      [x,n] = lap_don(f,ab(1),ab(2),tol);
                otherwise,       [x,n] = newton_raphson(f,(ab(1)+ab(2))/2,tol);
            end
            kq.Value = sprintf('%.10g',x); sl.Value = num2str(n);
            xx = linspace(ab(1),ab(2),400);
            plot(ax,xx,f(xx),'b-'); hold(ax,'on'); yline(ax,0,'k--');
            plot(ax,x,f(x),'ro','MarkerFaceColor','r'); hold(ax,'off');
            title(ax,'Đồ thị hàm số'); grid(ax,'on');
        catch e, loi(L,e); end
    end
end

%% ===== Tab Noi suy =====
function tabNoiSuy(tab)
[L,ax] = chia(tab,9);
lab(L,1,'Nhập dữ liệu x'); ex = ed(L,1,'1 2 4 5');
lab(L,2,'Nhập dữ liệu y'); ey = ed(L,2,'1 4 16 25');
lab(L,3,'Phương pháp');    pp = dd(L,3,{'Nội suy Newton','Nội suy Lagrange'});
lab(L,4,'Giá trị cần nội suy'); xq = ed(L,4,'3');
btn(L,5,'Nội suy',@tinh);
lab(L,6,'Đa thức nội suy'); es = ed(L,6,''); es.Editable='off';
lab(L,7,'Kết quả nội suy'); ev = ed(L,7,''); ev.Editable='off';
    function tinh(~,~)
        try
            x = parse_vec(ex.Value); y = parse_vec(ey.Value);
            if numel(x)~=numel(y) || numel(unique(x))~=numel(x), error('x, y phải cùng số phần tử và x không trùng nhau.'); end
            if strcmp(pp.Value,'Nội suy Newton'), p = noi_suy_newton(x,y); else, p = noi_suy_lagrange(x,y); end
            es.Value = poly_to_str(p);
            ev.Value = sprintf('%.8g', polyval(p,str2double(xq.Value)));
            xx = linspace(min(x),max(x),300);
            plot(ax,x,y,'ro','MarkerFaceColor','r'); hold(ax,'on');
            plot(ax,xx,polyval(p,xx),'b-'); hold(ax,'off');
            legend(ax,'Dữ liệu thực','Đa thức nội suy'); grid(ax,'on');
        catch e, loi(L,e); end
    end
end

%% ===== Tab Hoi quy =====
function tabHoiQuy(tab)
[L,ax] = chia(tab,9);
lab(L,1,'Nhập dữ liệu x'); ex = ed(L,1,'1 2 3 4 5');
lab(L,2,'Nhập dữ liệu y'); ey = ed(L,2,'2.1 3.9 6.2 7.8 10.1');
lab(L,3,'Phương pháp');    pp = dd(L,3,{'Tuyến tính','Hàm mũ (y=a·x^b)','Mũ e (y=a·e^(bx))','Logarit (y=a+b·ln x)'});
lab(L,4,'Giá trị cần dự đoán'); xq = ed(L,4,'6');
btn(L,5,'Hồi quy',@tinh);
lab(L,6,'Phương trình hồi quy'); er = ed(L,6,''); er.Editable='off';
lab(L,7,'Kết quả dự đoán'); ed7 = ed(L,7,''); ed7.Editable='off';
lab(L,8,'R²'); r2 = ed(L,8,''); r2.Editable='off';
    function tinh(~,~)
        try
            x = parse_vec(ex.Value); y = parse_vec(ey.Value);
            if numel(x)~=numel(y), error('x và y phải cùng số phần tử.'); end
            loai = find(strcmp(pp.Value,pp.Items));   % 1..4
            [a,b,fh,txt,R2] = hoi_quy(x,y,loai);
            er.Value = txt; r2.Value = sprintf('%.6f',R2);
            ed7.Value = sprintf('%.8g',fh(str2double(xq.Value)));
            xx = linspace(min(x),max(x),300);
            plot(ax,x,y,'ro','MarkerFaceColor','r'); hold(ax,'on');
            plot(ax,xx,fh(xx),'b-'); hold(ax,'off');
            legend(ax,'Dữ liệu thực','Đường hồi quy'); grid(ax,'on');
        catch e, loi(L,e); end
    end
end

%% ===== Tab Dao ham =====
function tabDaoHam(tab)
[L,ax] = chia(tab,11);
lab(L,1,'Nhập dữ liệu x'); ex = ed(L,1,'0 0.5 1 1.5 2');
lab(L,2,'Nhập dữ liệu y'); ey = ed(L,2,'0 0.25 1 2.25 4');
lab(L,3,'Hoặc nhập hàm số'); ef = ed(L,3,'');
lab(L,4,'Nhập bước h (để trống = lấy từ dữ liệu)'); eh = ed(L,4,'');
lab(L,5,'Sai số'); sd = dd(L,5,{'O(h)','O(h^2)'});
lab(L,6,'Phương pháp'); pp = dd(L,6,{'Xấp xỉ tiến','Xấp xỉ lùi','Xấp xỉ trung tâm'});
lab(L,7,'Giá trị cần tính đạo hàm'); x0 = ed(L,7,'1');
btn(L,8,'Tính đạo hàm',@tinh);
lab(L,9,'Kết quả'); kq = ed(L,9,''); kq.Editable='off';
    function tinh(~,~)
        try
            xv = str2double(x0.Value);
            if ~isempty(strtrim(ef.Value))
                F = parse_ham(ef.Value);
                if isempty(strtrim(eh.Value)), error('Nhập bước h khi dùng hàm số.'); end
                h = str2double(eh.Value);
                xx = linspace(xv-5*h,xv+5*h,200); plot(ax,xx,F(xx),'b-');
            else
                x = parse_vec(ex.Value); y = parse_vec(ey.Value);
                F = @(q) tra_bang(x,y,q);
                if isempty(strtrim(eh.Value)), h = x(2)-x(1); else, h = str2double(eh.Value); end
                plot(ax,x,y,'bo-');
            end
            hold(ax,'on'); plot(ax,xv,F(xv),'ro','MarkerFaceColor','r'); hold(ax,'off'); grid(ax,'on');
            bac = 1 + strcmp(sd.Value,'O(h^2)');
            [d,note] = dao_ham(F,xv,h,pp.Value,bac);
            kq.Value = sprintf('f''(%g) ≈ %.8g %s',xv,d,note);
        catch e, loi(L,e); end
    end
end

%% ===== Tab Tich phan =====
function tabTichPhan(tab)
[L,ax] = chia(tab,11);
lab(L,1,'Nhập dữ liệu x'); ex = ed(L,1,'');
lab(L,2,'Nhập dữ liệu y'); ey = ed(L,2,'');
lab(L,3,'Hoặc nhập hàm số'); ef = ed(L,3,'x^2');
lab(L,4,'Nhập cận [a b]'); eab = ed(L,4,'0 3');
lab(L,5,'Nhập N (số đoạn)'); en = ed(L,5,'6');
lab(L,6,'Phương pháp'); pp = dd(L,6,{'Hình thang','Simpson 1/3','Simpson 3/8'});
btn(L,7,'Tính tích phân',@tinh);
lab(L,8,'Kết quả'); kq = ed(L,8,''); kq.Editable='off';
    function tinh(~,~)
        try
            if ~isempty(strtrim(ef.Value))
                f = parse_ham(ef.Value); ab = parse_vec(eab.Value); N = round(str2double(en.Value));
                x = linspace(ab(1),ab(2),N+1); y = f(x);
                if isscalar(y), y = y*ones(size(x)); end
            else
                x = parse_vec(ex.Value); y = parse_vec(ey.Value);
                if numel(x)~=numel(y), error('x và y phải cùng số phần tử.'); end
            end
            switch pp.Value
                case 'Hình thang',  I = tp_hinh_thang(x,y);
                case 'Simpson 1/3', I = tp_simpson13(x,y);
                otherwise,          I = tp_simpson38(x,y);
            end
            kq.Value = sprintf('I ≈ %.10g',I);
            area(ax,x,y,'FaceAlpha',0.3); grid(ax,'on'); title(ax,'Vùng tích phân');
        catch e, loi(L,e); end
    end
end

%% ===== Tab Gioi thieu =====
function tabGioiThieu(tab)
g = uigridlayout(tab,[1 1]);
txt = {'ĐỀ TÀI: Ứng dụng giải bài toán Phương pháp tính bằng MATLAB App Designer','', ...
 'Thành viên & nhiệm vụ:', ...
 '1. Đinh Văn Thuận - 24207106 - (ghi nhiệm vụ)', ...
 '2. ........ - ........ - (nhiệm vụ)', ...
 '3. ........ - ........ - (nhiệm vụ)','', ...
 'Giới thiệu nhóm: (viết vài dòng)', ...
 'Chức năng: Nghiệm | Nội suy | Hồi quy | Đạo hàm | Tích phân'};
ta = uitextarea(g,'Value',txt,'Editable','off','FontSize',15);
end

%% ===== Ham tien ich giao dien =====
function [L,ax] = chia(tab,nrow)
g = uigridlayout(tab,[1 2]); g.ColumnWidth = {'1x','1x'};
L = uigridlayout(g,[nrow 2]); L.RowHeight = repmat({28},1,nrow); L.ColumnWidth = {170,'1x'};
ax = uiaxes(g);
end
function h = lab(L,r,t), h = uilabel(L,'Text',t); h.Layout.Row = r; h.Layout.Column = 1; end
function h = ed(L,r,v), h = uieditfield(L,'text','Value',v); h.Layout.Row = r; h.Layout.Column = 2; end
function h = dd(L,r,items), h = uidropdown(L,'Items',items); h.Layout.Row = r; h.Layout.Column = 2; end
function b = btn(L,r,t,cb), b = uibutton(L,'Text',t,'ButtonPushedFcn',cb); b.Layout.Row = r; b.Layout.Column = [1 2]; end
function loi(L,e), uialert(ancestor(L,'figure'),e.message,'Lỗi'); end
function v = tra_bang(x,y,q)
i = find(abs(x-q)<1e-9,1);
if isempty(i), error('Điểm x=%g không có trong bảng dữ liệu.',q); end
v = y(i);
end
