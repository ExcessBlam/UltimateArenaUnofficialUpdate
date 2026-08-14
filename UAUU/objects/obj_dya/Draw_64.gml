
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_font(font0);

draw_text(50,5,string_hash_to_newline("DYA MODE"));
draw_text(50,20,string_hash_to_newline("DAY " + string(global.TIME_DAYS)));
//draw_text(50,35,global.TIME_STRING);


if (global.GAME_SPEED == 0)
    draw_text(150,10,string_hash_to_newline("PAUSED"));
else
    draw_text(150,10,string_hash_to_newline("1X SPEED"));


