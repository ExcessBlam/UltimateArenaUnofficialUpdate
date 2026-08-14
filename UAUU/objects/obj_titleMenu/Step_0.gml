if(keyboard_check_pressed(vk_control))
{
    if(!instance_exists(obj_uiWindow))
    {
        ini_open("settings.ini");
        var e = floor(ini_read_real("settings","addcharacters",1));
        e = !e;
        ini_write_real("settings","addcharacters",e);
        ini_close();
        
        if(e == 0)
            ui_show_popup("Additional Default Characters#have been disabled.");
        else
            ui_show_popup("Additional Default Characters#have been enabled.");
    }
}

if(mouse_x != lmx || mouse_y != lmy || keyboard_check_pressed(vk_anykey))
{
    logo_timer = 0;
    depth = 50;
}
    
lmx = mouse_x;
lmy = mouse_y;

