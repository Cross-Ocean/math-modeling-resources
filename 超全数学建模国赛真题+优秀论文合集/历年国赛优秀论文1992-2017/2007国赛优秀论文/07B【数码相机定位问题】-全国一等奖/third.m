clear;clc;
load matlab
A=zeros(8,8);
b=zeros(8,1);
for i=1:2:7
        A(i,1)=x((i+1)/2,1);
        A(i,2)=x((i+1)/2,2);
        A(i,3)=1;
        A(i,7)=-xx((i+1)/2,1)*x((i+1)/2,1);
        A(i,8)=-xx((i+1)/2,1)*x((i+1)/2,2);
        b(i)=xx((i+1)/2,1);
end
for i=2:2:8
        A(i,4)=x(i/2,1);
        A(i,5)=x(i/2,2);
        A(i,6)=1;
        A(i,7)=-(xx(i/2,2)*x(i/2,1));
        A(i,8)=-(xx(i/2,2)*x(i/2,2));
        b(i)=xx(i/2,2);
end
z = A\b;
for i=1:4
    x(i,2)=x(i,2)-12;
end
for i=1:4
    point(i,1)=(z(1)*x(i,1)+z(2)*x(i,2)+z(3))/(z(7)*x(i,1)+z(8)*x(i,2)+1);
    point(i,2)=(z(4)*x(i,1)+z(5)*x(i,2)+z(6))/(z(7)*x(i,1)+z(8)*x(i,2)+1);
end