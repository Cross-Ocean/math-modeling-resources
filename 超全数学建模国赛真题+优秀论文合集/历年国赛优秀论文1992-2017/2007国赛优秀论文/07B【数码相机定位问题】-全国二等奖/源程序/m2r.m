function [r,t]=m2r(m)

m34=sqrt(sum(m(3,1:3).^2));
u0=m34^2*m(1,1:3)*m(3,1:3)';
v0=m34^2*m(2,1:3)*m(3,1:3)';
ax=m34^2*sqrt(sum(cross(m(1,1:3),m(3,1:3)).^2));
ay=m34^2*sqrt(sum(cross(m(2,1:3),m(3,1:3)).^2));
rt=[ax 0 u0 0;0 ay v0 0;0 0 1 0]\m;
r=rt(1:3,1:3);
t=rt(1:3,3);