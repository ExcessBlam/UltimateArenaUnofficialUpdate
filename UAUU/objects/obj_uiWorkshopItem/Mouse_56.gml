if(zui_get_hover()) 
{
    audio_play_sound(snd_blip,0,0);
    //steam_activate_overlay_browser("https://steamcommunity.com/sharedfiles/filedetails/?id=" + workshopID);
    
    var i0 = name;
    var i1 = description;
    var i2 = visibility;
    var i3 = workshopID;
    global.workshopID = i3;
    
    with(obj_setup)
        workshopDesc = i1;
    
    with(obj_uiWindow)
        if(wID == "Bless")
            zui_destroy();
    create_window_workshop1(i0,i1,i2,i3);
}

