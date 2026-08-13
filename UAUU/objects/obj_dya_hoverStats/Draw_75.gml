var WS = GUIW;//global.WSCALE;
var HS = GUIH;//global.HSCALE;

if(instance_exists(global.mapwindow))
{
    if(global.mapwindow.__hover == 1)
    {
        var xPos = (global.__zui_mx-global.mapwindow.__x);
        var yPos = (global.__zui_my-global.mapwindow.__y);
        
        xPos *= (720/(global.HSCALE*(1)));
        yPos *= (480/(global.HSCALE*(480/720)));
        
        yPos -= 18;
        
        c = instance_nearest(xPos,yPos,obj_dya_fighter)
        if(instance_exists(c))
        {
            var dis = 10 * (global.HSCALE/1280)
            if(dif(c.x,xPos) < dis)
                if(dif(c.y,yPos) < dis)
                    draw_hover_stats(c);
        }
    }
}

