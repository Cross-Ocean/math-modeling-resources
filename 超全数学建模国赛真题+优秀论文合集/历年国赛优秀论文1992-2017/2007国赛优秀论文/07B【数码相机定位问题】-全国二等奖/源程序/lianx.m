function y=lianx(up,dn)

y=zeros(768,1024);
k=-(up-dn)/768;
for i=1:768
    y(i,ceil(k*i+up))=1;
end
y=logical(y);