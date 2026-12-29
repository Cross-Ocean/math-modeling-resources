function y=jiaod(x1,x2,y1,y2)

syms x y;
s=solve('(x-x1(1))/(y-x1(2))=(x2(1) -x1(1))/(x2(2) -x1(2))','(x- y1(1))/(y- y1(2))=(y2(1) - y1(1))/(y2(2) - y1(2))');
y=[eval(s.x) eval(s.y)];