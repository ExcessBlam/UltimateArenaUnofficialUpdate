fighterGrabbed = noone;
if(instance_exists(global.mapwindow))
{
    if(global.mapwindow.__hover == 1)
    {
        var xPos = (global.__zui_mx-global.mapwindow.__x);
        var yPos = (global.__zui_my-global.mapwindow.__y);
        
        xPos *= (720/(global.HSCALE*(1)));
        yPos *= (440/(global.HSCALE*(440/720)));
        yPos -= 20
        
        with(obj_dya_fighter)
        {
            if(abs(xPos - x) < 8*(global.HSCALE/720))
            {
                if(abs(yPos - y) < 8*(global.HSCALE/720))
                {
                    other.fighterGrabbed = id;
                    grabbed = 1;
                    ySave = y;
                    //instance_destroy();
                    exit;
                }
            }
        }
    }
}

