clf         % 清空图形框。
a=0.0678; 
b=0.0048;
y0=11.2704;    %1989年的人口数，即人口初始值。
x=1989:0.1:2089;       %绘图范围
y=a.*y0.*exp(a.*(x-1989))./(a-b.*y0+b.*y0.*exp(a.*(x-1989)));         %logistic增长函数
plot(x,y);       
xlabel('年龄 x')        %标记x轴表示内容
ylabel('总人口数 y')    %标记y轴表示内容
title('总人口数随时间的变化')     %标记标题
hold on
x=1980:5:2120;          
y=a/b;
plot(x,y,'r.','MarkerSize',5)         %标出极值线
text(1980,14,'\fontsize{16}\uparrow\ity=14.1250\fontname{隶书}极值')  %辅助操作，标记极值线的的数值
    


