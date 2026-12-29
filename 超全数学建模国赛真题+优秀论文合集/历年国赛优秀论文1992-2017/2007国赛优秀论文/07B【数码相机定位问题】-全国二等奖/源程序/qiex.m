function y=qiex(lf2)

y=[];nn=0;k=0;
for i=710:730
    for j=555:575
        newl=lianx(i,j);
        nn=ncross(newl,lf2);
        if 0<nn && nn<4
             y=[y;i j];
% k=k+1
        end
    end
end
% y=logical(y);