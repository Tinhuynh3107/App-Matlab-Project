function f = parse_ham(s)
% Chuyen chuoi 'x^2-3*x' thanh ham f(x) tinh duoc cho vector
s = regexprep(char(s),'(?<!\.)([\^\*\/])','.$1');
f = str2func(['@(x) ' s]);
end
