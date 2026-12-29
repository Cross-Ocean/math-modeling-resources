%function daixieleslie(l1,l2,l3,x0,y0,z0)
changecity=0.005124715;
changetown=0.00820027659;
w1=zeros(91,95);
w2=zeros(91,95);
w3=zeros(91,95);
for i=1:95
    w1(:,i)=l1*x0;
    w2(:,i)=l2*y0;
    w3(:,i)=l3*z0;
    w3(:,i)=(1-changetown)*w3(:,i);
    w2(:,i)=(1-changecity)*w2(:,i)+w3(:,i)*changetown;
    w1(:,i)=w1(:,i)+w2(:,i)*changecity;
    x0=w1(:,i);
    y0=w2(:,i);
    z0=w3(:,i);
end
    
    
    
    