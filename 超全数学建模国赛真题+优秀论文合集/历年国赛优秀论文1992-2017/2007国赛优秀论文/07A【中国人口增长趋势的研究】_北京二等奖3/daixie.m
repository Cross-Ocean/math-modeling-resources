function M=daixie(data,N)
t=length(data);
for i=1:N
    new(i)=huise(data,1);%调用灰色预测模型进行一年的预测
    data(1)=[];%去掉旧值
    data(t)=new(i);%添加新值
end
format bank;
M=new';