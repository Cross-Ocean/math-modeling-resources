%由像素坐标向向平面坐标的转换
%图三的原始大小 高203.2 mm  宽270.9mm
clear;clc;clear all;
a0=load('data.txt');
x1=a0(:,1);
y1=a0(:,2);
x2=x1-512;
y2=y1-384;
x=x2./3.78
y=y2./3.78