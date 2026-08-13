
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_font(font0);

if(global.GAMETYPE == 1)
    draw_text(50,5,string_hash_to_newline("GAME \\#" + string(global.currentgame)));
else
    draw_text(50,5,string_hash_to_newline("ARENA MODE"));
draw_text(50,20,string_hash_to_newline("DAY " + string(global.TIME_DAYS)));
draw_text(50,35,string_hash_to_newline(global.TIME_STRING));


if (global.GAME_SPEED == 0)
    draw_text(150,10,string_hash_to_newline("PAUSED"));
else
    draw_text(150,10,string_hash_to_newline(string(floor(60/global.GAME_SPEED*10*(global.extraFrames+1))) + "X SPEED"));

if(global.newsLook)
    draw_sprite(spr_notification,ni,255+44*7,10);

