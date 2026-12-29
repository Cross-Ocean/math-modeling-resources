function tl=ncross(x,y)

spn=564:722;
tl=sum(sum(x(:,spn).*y(:,spn)));