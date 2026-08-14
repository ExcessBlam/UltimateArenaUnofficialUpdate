with (zui_main()) 
{
    //ui_show_popup("More features on the way,#thank you for playing!");
    with (zui_create(GUIW/2, GUIH / 2 + 226, obj_uiButton)) 
    {
        zui_set_size(260, 48);
        caption = "Quick Match";
        callback = title_buttons;
        tooltip = "Pick a map and fighters and watch them battle in the Ultimate Arena!"
        bID = 0;
    }
    
    with (zui_create(GUIW/2 + 100, GUIH / 2  + 270, obj_uiButton)) 
    {
         //zui_set_anchor(0, 0);
         zui_set_size(190, 24);
         caption = "Endless Arena";
         callback = title_buttons;
         tooltip = "Endlessly play matches back to back, great for casual viewing"
         bID = 12;
    }
    with (zui_create(GUIW/2 + 100, GUIH / 2  + 300, obj_uiButton)) 
    {
         //zui_set_anchor(0, 0);
         zui_set_size(190, 24);
         caption = "Settings";
         callback = title_buttons;
         tooltip = "Opens the settings menu"
         bID = 5;
    }    
    with (zui_create(GUIW/2 + 100, GUIH / 2  + 330, obj_uiButton)) 
    {
         //zui_set_anchor(0, 0);
         zui_set_size(190, 24);
         caption = "Exit Game";
         callback = title_buttons;
         tooltip = "Return to the desktop"
         bID = 3;
    }
    
    with (zui_create(GUIW/2 - 100, GUIH / 2  + 270, obj_uiButton)) 
    {
         zui_set_size(190, 24);
         caption = "Editors";
         callback = title_buttons;
         tooltip = "Add and edit Maps, Fighters, Events, and Text"
         bID = 4;
    }
    with (zui_create(GUIW/2 - 100, GUIH / 2  + 300, obj_uiButton)) 
    {
         zui_set_size(190, 24);
         caption = "Steam Workshop";
         tooltip = "Opens the Steam Workshop where you can browse people's creations to add to your game!"
         callback = title_buttons;
         bID = 23;
    }
    with (zui_create(GUIW/2 - 100, GUIH / 2  + 330, obj_uiButton)) 
    {
         zui_set_size(190, 24);
         caption = "Defend Your Arena";
         tooltip = "A spin-off game mode where you defend the Ultimate Arena from intruders!"
         callback = title_buttons;
         bID = 22;
    }
    
    with (zui_create(GUIW/2 + 590, GUIH / 2  + 300, obj_uiImageButton)) 
    {
         //github
         zui_set_size(80, 80);
         callback = title_buttons;
         image = spr_menuIcons;
         imgAnchor = 1;
         type = 0;
         bID = 11;
    }
    with (zui_create(GUIW/2 + 590, GUIH / 2  + 210, obj_uiImageButton)) 
    {
         zui_set_size(80, 80);
         caption = "Facebook";
         callback = title_buttons;
         image = spr_menuIcons;
         imgAnchor = 1;
         type = 1;
         bID = 13;
    }
    with (zui_create(GUIW/2 + 590, GUIH / 2  + 120, obj_uiImageButton)) 
    {
         zui_set_size(80, 80);
         caption = "Twitter";
         callback = title_buttons;
         image = spr_menuIcons;
         imgAnchor = 1;
         type = 2;
         bID = 14;
    }
    with (zui_create(GUIW/2 + 590, GUIH / 2  + 30, obj_uiImageButton)) 
    {
         zui_set_size(80, 80);
         caption = "Discord";
         callback = title_buttons;
         image = spr_menuIcons;
         imgAnchor = 1;
         type = 3;
         bID = 18;
    }
    with (zui_create(GUIW/2 + 590, GUIH / 2  - 60, obj_uiImageButton)) 
    {
         zui_set_size(80, 80);
         caption = "Twitch";
         callback = title_buttons;
         image = spr_menuIcons;
         imgAnchor = 1;
         type = 4;
         bID = 19;
    }
    
}


