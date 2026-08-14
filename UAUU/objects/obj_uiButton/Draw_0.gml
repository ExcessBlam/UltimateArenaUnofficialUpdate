if(__enabled)
{
    if(zui_get_hover()) 
    {
        if(pressed)
        {
            draw_set_color($aaaaaa);
            hoverTimer = 0;
        }
        else
        {
            draw_set_color($cccccc); 
            hoverTimer++;
        }
    } 
    else 
    {
        draw_set_color($ffffff);
        hoverTimer = 0;
    }
    
    ui_draw_sprite_panel(spr_button, type, 8, -6, -6, __width + 12, __height + 12);
    
    draw_set_font(font0);
    draw_set_halign(1);
    draw_set_valign(1);
    draw_set_color(merge_colour(draw_get_colour(), 0, 0.1));
    draw_text(floor(__width * 0.5),floor(__height * 0.5), string_hash_to_newline(caption));
    
    if(hoverTimer > 45 && tooltip != "")
    {
        if(!instance_exists(obj_tooltip))
        {
            with(instance_create(mouse_x+25,mouse_y,obj_tooltip))
                text = other.tooltip;
                
            hoverTimer = -1500;
        }
    }
}

