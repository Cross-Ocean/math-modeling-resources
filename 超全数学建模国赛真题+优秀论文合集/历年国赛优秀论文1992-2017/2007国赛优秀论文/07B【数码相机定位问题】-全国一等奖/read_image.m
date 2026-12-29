clear
clc
A=imread('clip002.jpg');
for i=1:768
    for j=1:1024
        if (A(i,j)>=180)
            A(i,j)=0;
        else
           A(i,j)=255; 
        end
    end
end
c=edge(A);
for i=1:768
    cc(769-i,:)=c(i,:);
end