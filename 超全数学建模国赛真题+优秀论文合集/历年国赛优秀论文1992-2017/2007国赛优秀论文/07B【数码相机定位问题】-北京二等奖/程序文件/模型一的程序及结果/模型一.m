clear;clc;clear all;
[x,cmap]=imread('pic.jpg');  %读取图像的数据阵和色图阵
image(x)
colormap(cmap)
xlabel('x');
ylabel('y');
title('the figure of image');

text(300,560,'E');
text(250,200,'A');
text(500,200,'B');
text(700,220,'C');
text(600,560,'D');
grid  ;

