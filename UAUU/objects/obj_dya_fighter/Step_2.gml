for(var i = 1;i < 5;i++)
    yArray[i-1] = yArray[i];
yArray[4] = y;

for(var i = 1;i < 5;i++)
    xArray[i-1] = xArray[i];
xArray[4] = x;

x = clamp(x,0,720);

