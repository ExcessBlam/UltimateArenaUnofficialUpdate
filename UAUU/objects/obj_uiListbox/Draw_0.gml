if (zui_get_hover()) 
{
    if (pressed)
        draw_set_color($cccccc);
    else
        draw_set_color($aaaaaa); 
} 
else 
{
    draw_set_color($ffffff);
}

draw_set_font(font0);
if(sliderPos != 0)
    offset = (length * 16 - __height) * (((100 / (__height - 23)) * (sliderPos))/100);
else
    offset = 0
    
for(i=0;i<=length;i++)
{
    ypos[i] = (i*16) - offset;
}

draw_set_color($ffffff);
ui_draw_sprite_panel(spr_windowPanel, 0, 16, -15, -15, __width + 30, __height + 30);
draw_set_valign(fa_middle);
draw_set_halign(fa_left);
for(i = 0;i < length;i++)
{
    
    if(ypos[i] < __height - 15 && ypos[i] > -1)
    {
        if (draw_callback >= 0)
        {
            script_execute(draw_callback,id)
        }
        else
        {
            ui_draw_sprite_panel(spr_listBoxItem, 0, 16, 0, ypos[i], __width - 15, 16);
            draw_text(4,(ypos[i] + 7),string_hash_to_newline(list[i]));
            if(sID == i)
            {
                draw_set_alpha(.7);
                draw_rectangle(0, ypos[sID], __width - 15, ypos[sID]+16, 0);
                draw_set_alpha(1);
                draw_set_colour(c_black);
                draw_text(4,(ypos[sID] + 7),string_hash_to_newline(list[sID]));
                draw_set_colour(c_white);
            }
        }
    }
}

