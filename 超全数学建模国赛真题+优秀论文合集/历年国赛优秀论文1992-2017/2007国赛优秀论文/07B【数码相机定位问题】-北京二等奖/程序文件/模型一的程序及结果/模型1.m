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
grid  ;

x1=x(1:384,1:1024);
x2=x(385:768,1:1024);
for i=1:384
    for j=1:1024
        if x1(i,j)>50
            x1(i,j)=0;
        end
        if x2(i,j)>50
            x2(i,j)=0;
        end
    end
end
%求A点的中心


for i=1:384
    for j=1:370
        if x1(i,j)~=0
            pa(:,i)=i;
            qa(:,j)=j;
        end
    end
end

pa1=max(pa);
qa1=max(qa);
for i=1:pa1
    if pa(:,i)~=0
       pa2=pa(:,i);
       break
    end
 
end
for i=1:qa1
    if qa(:,i)~=0
       qa2=qa(:,i);
       break
    end
 
end
ACX=(qa1+qa2)/2     %A点中心横坐标
ACY=(pa1+pa2)/2     %A点中心纵坐标
%求B点中心
for i=1:384
    for j=371:500
        if x1(i,j)~=0
            pb(:,i)=i;
            qb(:,j)=j;
        end
    end
end


pb1=max(pb);
qb1=max(qb);
for i=1:pb1
    if pb(:,i)~=0
       pb2=pb(:,i);
       break
    end
 
end
for i=1:qb1
    if qb(:,i)~=0
       qb2=qb(:,i);
       break
    end
 
end
BCX=(qb1+qb2)/2     %B点中心横坐标
BCY=(pb1+pb2)/2     %B点中心纵坐标

%求C点中心
for i=1:384
    for j=500:1024
        if x1(i,j)~=0
            pc(:,i)=i;
            qc(:,j)=j;
        end
    end
end


pc1=max(pc);
qc1=max(qc);
for i=1:pc1
    if pc(:,i)~=0
       pc2=pc(:,i);
       break
    end
 
end
for i=1:qc1
    if qc(:,i)~=0
       qc2=qc(:,i);
       break
    end
 
end
CCX=(qc1+qc2)/2     %C点中心横坐标
CCY=(pc1+pc2)/2     %C点中心纵坐标

%求E点中心
for i=1:384
    for j=1:500
        if x2(i,j)~=0
            pe(:,i)=i+384;
            qe(:,j)=j;
        end
    end
end


pe1=max(pe);
qe1=max(qe);
for i=1:pe1
    if pe(:,i)~=0
       pe2=pe(:,i);
       break
    end
 
end
for i=1:qe1
    if qe(:,i)~=0
       qe2=qe(:,i);
       break
    end
 
end
ECX=(qe1+qe2)/2     %E点中心横坐标
ECY=(pe1+pe2)/2     %E点中心纵坐标

%求D点中心
for i=1:384
    for j=501:1024
        if x2(i,j)~=0
            pd(:,i)=i+384;
            qd(:,j)=j;
        end
    end
end


pd1=max(pd);
qd1=max(qd);
for i=1:pd1
    if pd(:,i)~=0
       pd2=pd(:,i);
       break
    end
 
end
for i=1:qd1
    if qd(:,i)~=0
       qd2=qd(:,i);
       break
    end
 
end
DCX=(qd1+qd2)/2     %D点中心横坐标
DCY=(pd1+pd2)/2     %D点中心纵坐标









