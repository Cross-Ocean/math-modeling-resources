function y=rqiex(lf2)

y=[];nn=0;k=0;
for i=530:550
    for j=520:540
        newl=rlianx(i,j);
        nn=rncross(newl,lf2);
        if 0<nn && nn<5
             y=[y;i j];
% k=k+1
        end
    end
end
% y=logical(y);