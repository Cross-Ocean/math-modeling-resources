function tl=rncross(x,y)

spn=530:540;
tl=sum(sum(x(spn,:).*y(spn,:)));