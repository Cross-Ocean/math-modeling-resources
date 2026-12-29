
clc
clear
x=load('world.txt');
X=load('pixel.txt');
Xf=X(:,1);
Yf=X(:,2);
xw=x(:,1);
yw=x(:,2);
[M,N]=size(x);
zw=zeros(M,1);
Ncx=1;
Nfx=1;
Cx=512;
Cy=384;
dx=0.2645503;
dy=0.2645503;
sx=1;
[R, T, f, k1] = Tsai(Xf, Yf, xw, yw, zw, Ncx, Nfx, dx, dy, Cx, Cy, sx)