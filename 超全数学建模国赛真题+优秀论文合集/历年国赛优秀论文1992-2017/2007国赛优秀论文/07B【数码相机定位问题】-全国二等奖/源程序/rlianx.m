function y=rlianx(up,dn)

y=zeros(768,1024);
k=-(up-dn)/1024;
for i=1:1024
    y(ceil(k*i+up),i)=1;
end
y=logical(y);