draw_set_color($ffffff);
offset = 0;
ui_draw_sprite_panel(spr_listBox, type, 8, 0, zui_get_parent().__height-1+offset, 16, zui_get_parent().__height+2);
draw_sprite(spr_scrollBox,0,1,zui_get_parent().__height+sliderPos);

draw_set_font(font0);
draw_set_halign(1);
draw_set_valign(1);
draw_set_color(merge_colour(draw_get_colour(), 0, 0.1));

