function g=guiyi(c)
in=min(c);ax=max(c);
for i=1:length(c)
    g(i)=1.01+0.1*((c(i)-in)/(ax-in));
end
g';