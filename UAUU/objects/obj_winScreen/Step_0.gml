if(global.ENDLESS == 0)
{

    if (keyboard_check_pressed(ord("R")))
    {
        room_restart();
    }
    else if (keyboard_check_pressed(vk_enter))
    {
        file_delete("text.ini");
        room_goto(rm_title);
    }
    if(keyboard_check_pressed(vk_control))
    {
        var file;
        file = get_save_filename("Ultimate Arena Log|*.txt", "log.txt");
        if(file != "")
        {
            var nf = file_text_open_write(file);
            for(var i = 0;i < global.logi;i++)
            {
                file_text_write_string(nf, global.log[i]);
                file_text_writeln(nf);
            }
            file_text_close(nf);
        }
    }
    
}
else if(global.ENDLESS == 1)
{
    room_restart();
}

if(!surface_exists(winSurf))
    winSurf = surface_create(1280,720);

surface_set_target(winSurf)
draw_clear_alpha(c_black,.7);
draw_set_alpha(.95);
draw_set_color(c_black);
draw_set_font(font3);

draw_rectangle(100,100,1180,620,false);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_valign(fa_top);

var txt = "";
txt+= "2st PLACE: " + global.NAMES[global.fighter_place[2]] + "#";
txt+= "3rd PLACE: " + global.NAMES[global.fighter_place[3]] + "#";
txt+= "4th PLACE: " + global.NAMES[global.fighter_place[4]] + "#";

draw_set_halign(fa_center); 
draw_text(room_width/2,140,string_hash_to_newline("THE WINNER OF THE ULTIMATE ARENA IS####" + global.NAMES[global.fighter_place[1]]));
draw_text(260,460,string_hash_to_newline("RUNNER UPS"));
draw_set_font(font0);
draw_text(160,500,string_hash_to_newline("2nd Place####" + global.NAMES[global.fighter_place[2]]));
draw_text(260,500,string_hash_to_newline("3rd Place####" + global.NAMES[global.fighter_place[3]]));
draw_text(360,500,string_hash_to_newline("4th Place####" + global.NAMES[global.fighter_place[4]]));
draw_text(500,500,string_hash_to_newline("Last Place####" + global.NAMES[global.fighter_place[global.fighters]]));

draw_text(256,380,string_hash_to_newline("Participants#" + string(global.fighters)));
draw_text(448,380,string_hash_to_newline("Update Count#" + string(global.update_count)));
draw_text(640,380,string_hash_to_newline("Homicides#" + string(global.kill_count)));
draw_text(832,380,string_hash_to_newline("Event Count#" + string(global.event_count)));
draw_text(1024,380,string_hash_to_newline("Killed By Events#" + string(global.event_kills)));

draw_set_halign(fa_right);
draw_text(1120,500,string_hash_to_newline("Press CTRL to save a log of the match#Press R to restart the match under the same conditions#Press ENTER to return to the Main Menu"));

texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[global.fighter_place[1]],0,room_width/2 - 50,182,100,100);

draw_sprite_stretched(global.IMAGES[global.fighter_place[2]],0,140,519,40,40);
draw_sprite_stretched(global.IMAGES[global.fighter_place[3]],0,240,519,40,40);
draw_sprite_stretched(global.IMAGES[global.fighter_place[4]],0,340,519,40,40);
draw_sprite_stretched(global.IMAGES[global.fighter_place[global.fighters]],0,480,519,40,40);

texture_set_interpolation(0);

draw_set_halign(fa_left); 


part_system_drawit(Sname);
surface_reset_target();

