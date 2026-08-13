if(drawGui == 1)
{
    if(zui_get_hover()) 
    {
        if(pressed)
        {
            darken = 2;
            hoverTimer = 0;
        }
        else
        {
            darken = 1;
            hoverTimer++;
        }
    } 
    else 
    {
        darken = 0;
        hoverTimer = 0;
    }
    
    if(hoverTimer > 45 && tooltip != "")
    {
        if(!instance_exists(obj_tooltip))
        {
            with(instance_create(mouse_x+25,mouse_y,obj_tooltip))
                text = other.tooltip;
                
            hoverTimer = -1500;
        }
    }
    
    ui_draw_sprite_panel(spr_button, 0, 8, -6, -6, __width + 12, __height + 12);
    
    if(darken == 1)
    {
        draw_set_alpha(.60)
    }
    else if(darken == 2)
    {
        draw_set_alpha(.3)
    } 
    
    if(imgAnchor == 0)
        draw_sprite_stretched_ext(image,type,1,1,zui_get_width()-2,zui_get_height()-2,color,1);
    else if(imgAnchor == 1)
        draw_sprite(image,type,zui_get_width()/2,zui_get_height()/2);
        
    draw_set_alpha(1);  
}

