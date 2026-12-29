function w=leslie(L,X)
w=zeros(91,50);
for i=1:50
    w(:,i)=L^(25+i)*X;
end
