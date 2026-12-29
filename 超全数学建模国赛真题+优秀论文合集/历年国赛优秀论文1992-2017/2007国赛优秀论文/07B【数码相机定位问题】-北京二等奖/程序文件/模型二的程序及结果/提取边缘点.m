clear;clc;clear all;
[x,cmap]=imread('pic.jpg');  %读取图像的数据阵和色图阵
image(x)
colormap(cmap)
xlabel('x');
ylabel('y');
title('the figure of image');
%标出各个像点
text(300,560,'E');
text(250,200,'A');
text(500,200,'B');
text(700,220,'C');
text(600,560,'D');
grid minor ;

x1=x(1:384,1:1024);
x2=x(385:768,1:1024);
for i=1:384
    for j=1:1024
        if x1(i,j)<=50
            x1(i,j)=0;
        end
        if x2(i,j)<=50
            x2(i,j)=0;
        end
    end
end
k=1;l=1;
for i=1:384
    for j=1:370
        if x1(i,j)==0 & (x1(i-1,j)~=0 | x1(i+1,j)~=0 |x1(i,j-1)~=0 | x1(i,j+1)~=0)
             m(k)=i ;
             k=k+1;
            n(l)=j;
            l=l+1;
        end
    end 
end
m1=m';
n1=n';
k=1;l=1;
for i=1:384
    for j=371:500
        if x1(i,j)==0 & (x1(i-1,j)~=0 | x1(i+1,j)~=0 |x1(i,j-1)~=0 | x1(i,j+1)~=0)
             mb(k)=i ;
             k=k+1;
            nb(l)=j;
            l=l+1;
        end
    end 
end
m2=mb';
n2=nb';

k=1;l=1;
for i=1:384
    for j=501:1024
        if x1(i,j)==0 & (x1(i-1,j)~=0 | x1(i+1,j)~=0 |x1(i,j-1)~=0 | x1(i,j+1)~=0)
             mc(k)=i ;
             k=k+1;
            nc(l)=j;
            l=l+1;
        end
    end 
end
m3=mc';
n3=nc';

k=1;l=1;
for i=1:384
    for j=1:500
        if x2(i,j)==0 & (x2(i-1,j)~=0 | x2(i+1,j)~=0 |x2(i,j-1)~=0 | x2(i,j+1)~=0)
             me(k)=i+384 ;
             k=k+1;
            ne(l)=j;
            l=l+1;
        end
    end 
end
m5=me';
n5=ne';

k=1;l=1;
for i=1:384
    for j=501:1024
        if x2(i,j)==0 & (x2(i-1,j)~=0 | x2(i+1,j)~=0 |x2(i,j-1)~=0 | x2(i,j+1)~=0)
             md(k)=i+384 ;
             k=k+1;
            nd(l)=j;
            l=l+1;
        end
    end 
end
m4=md';
n4=nd';





