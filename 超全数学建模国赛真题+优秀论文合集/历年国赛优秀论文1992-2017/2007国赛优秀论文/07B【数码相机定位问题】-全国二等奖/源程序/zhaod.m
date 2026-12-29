function y=zhaod(mie,ad,bd)

syms x y z p q r;
s=solve('x/y=ad(1)/ad(2)','x/z=ad(1)/ad(3)','p/q=bd(1)/bd(2)','p/r=bd(1)/bd(3)','(x-p)/(y-q)=mie(1)/mie(2)','(x-p)^2+(y-q)^2+(z-r)^2=378^2');
y=[eval(s.x) eval(s.y) eval(s.z) eval(s.p) eval(s.q) eval(s.r) ];
y=y(1,:);