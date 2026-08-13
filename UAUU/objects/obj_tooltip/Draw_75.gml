draw_set_color(c_black)

draw_set_alpha(.5);
draw_rectangle(x-5,y-9,x+5+sw,y+9,0);
draw_set_alpha(1);
draw_set_color(c_aqua);
draw_rectangle(x-5,y-9,x+5+sw,y+9,1);

draw_set_font(font0);
draw_set_halign(fa_left);
draw_set_valign(1);
draw_set_color($ffffff);

if(sw == 0)
    sw = string_width(string_hash_to_newline(text));


draw_text(x, y, string_hash_to_newline(text));

