var WS = global.WSCALE;
var HS = global.HSCALE;

if(instance_exists(global.mapwindow))
{
    if(global.mapwindow.__hover == 1)
    {
        var xPos = (global.__zui_mx-global.mapwindow.__x);
        var yPos = (global.__zui_my-global.mapwindow.__y);
        
        var s = 512;
        
        xPos *= (s/(global.HSCALE*(s/720)));
        yPos *= (s/(global.HSCALE*(s/720)));
        
        xPos /= global.gs;
        yPos /= global.gs;
        
        yPos -= 24;
        
        show_debug_message("XPOS: " + string(xPos));
        show_debug_message("YPOS: " + string(yPos));
        //show_debug_message("XPOS: " + string(xPos));
        //show_debug_message("XPOS: " + string(xPos));
        
        c = instance_nearest(xPos,yPos,obj_fighter)
        show_debug_message("CXPOS: " + string(c.x));
        show_debug_message("CYPOS: " + string(c.y));
        if(instance_exists(c))
        {
            var dis = 10 * (global.gs)
            if(dif(c.x,xPos) < dis)
                if(dif(c.y,yPos) < dis)
                    draw_hover_stats(c);
        }
    }
}

