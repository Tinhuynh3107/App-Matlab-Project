function v = parse_vec(s)
% '1 2 3', '1,2,3', '[1;2;3]' -> vector hang
v = sscanf(regexprep(char(s),'[\[\],;]',' '),'%f')';
if isempty(v), error('Dữ liệu nhập không hợp lệ.'); end
end
