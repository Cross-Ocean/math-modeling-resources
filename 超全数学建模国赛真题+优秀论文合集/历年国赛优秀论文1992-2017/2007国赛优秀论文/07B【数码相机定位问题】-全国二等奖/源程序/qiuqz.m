function y=qiuqz(up,dn,cdata)
% 求切点坐标值
% 输入：up----切线在上框上的位置参数，由切线函数的结果送入
% dn----切线在下框上的位置参数，由切线函数的结果送入
% cdata----要分析的像平面椭圆边界
% 输出：y----一系列切点坐标值
% 图像：切线与椭圆相对位置关系图
kj=find(logical(rlianx(up,dn)).*cdata==1);
y=getxy(kj);
image(logical(lianx(up,dn))|cdata)   % 图像：切线与椭圆相对位置关系图
colormap([1 1 1;0 0 0])
