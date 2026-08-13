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
        
        var c = instance_nearest(xPos,yPos,obj_fighter);
        var open = 0;
        var d = c.fighterID
        var dis = 10 * (global.gs)
        if(dif(c.x,xPos) < dis)
            if(dif(c.y,yPos) < dis)
                open = 1;
    
    
        if (d > 0 && global.DEATH_ARRAY[d] == 0 && instance_number(obj_uiWindow) < 100 && open == 1)
        {
            with (obj_uiWindowCaption) 
            {
                if(caption == global.NAMES[d] + " - Fighter \\#" + string(d))
                    exit;
            }
            with (zui_main()) 
            {
                create_window_fighter(d);
            }
        }
    }
}

