function tag_select_draw_ui() {
	ui_draw_sprite_panel(spr_listBoxItem, 0, 16, 0, ypos[i], __width - 15, 16);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_left);

	if(sID == i)
	{
	    draw_set_alpha(.7);
	    draw_rectangle(0, ypos[sID], __width - 15, ypos[sID]+16, 0);
	    draw_set_alpha(1);
	    draw_set_colour(c_black);
	    if(string_width(string_hash_to_newline(list[sID])) > __width-32){
	        var s = list[sID];
	        while(string_width(string_hash_to_newline(s)) > __width-32-string_width(string_hash_to_newline("...")))
	            s = string_delete(s,string_length(s),1);
	        draw_text(22,(ypos[i] + 7),string_hash_to_newline(s+"..."));
	    }
	    else
	        draw_text(22,(ypos[sID] + 7),string_hash_to_newline(list[sID]));
    
	    draw_set_colour(c_white);
	}
	else
	{
	    if(string_width(string_hash_to_newline(list[i])) > __width-32)
	    {
	        var s = list[i];
	        while(string_width(string_hash_to_newline(s)) > __width-32-string_width(string_hash_to_newline("...")))
	            s = string_delete(s,string_length(s),1);
	        draw_text(22,(ypos[i] + 7),string_hash_to_newline(s+"..."));
	    }
	    else
	        draw_text(22,(ypos[i] + 7),string_hash_to_newline(list[i]))
	}
	draw_rectangle_colour(3,ypos[i]+1,15,ypos[i]+12,c_green,c_green,c_green,c_green,selected[i]);

	draw_set_color(c_white);



}
