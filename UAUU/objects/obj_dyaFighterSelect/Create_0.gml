global.IDselected = -1;
global.GAME_SPEED = 12;
global.SAVE_SPEED = 12;

regen = 1;
startgame = 0;
search = "";

var WS = global.WSCALE;
var HS = global.HSCALE;

global.custom_sounds = 0;
with (zui_main()) 
{
    with (zui_create(0, 0, obj_uiWindow, -1))
    {
        zui_set_anchor(0,0);
        zui_set_size(260,display_get_gui_height());
        zui_set_position(0,0);
        wID = "Select Characters";
        with(zui_create(0,0,obj_uiWindowCaption))
        {
            caption = "Select Characters";
        }

        with(zui_create(0,24,obj_uiListbox))
        {
            zui_set_anchor(0,0);
            zui_set_size(260,display_get_gui_height()-100);
            callback = dya_fighter_select_buttons;
            initialize_listbox(global.cNAME);
            global.select_list = id;
            draw_callback = fighter_select_draw_ui;
            type = 1;
            for(i=length-1;i>=0; i--)
            {
                selected[i] = 1;
            }
            
            other.listID = id;
            with(zui_create(0,0,obj_uiListboxScroll)){}
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(150, 30);
            caption = "Toggle Selection";
            callback = selection_ui;
            bID = 0;
            listID = other.listID;
        }
        
        with (zui_create(159, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(96, 30);
            caption = "Clear";
            callback = selection_ui;
            bID = 1;
            listID = other.listID;
        }
    }
    
    with (zui_create(540, 10, obj_uiWindow, -1))
    {
        wID = "Selected Character";
        callback  = dya_fighter_select_buttons;
        zui_set_size(250,200);
        zui_set_position(WS * .4,HS * .5 - 230);
        imgFrame = 0;
        //zui_set_position(WS * .4,floor(HS * .2));
        
        with (zui_create(5, __height - 105, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Search";
            callback = dya_fighter_select_buttons;
            bID = 17;
            
        }
        
        with (zui_create(5, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Select By Tag";
            callback = dya_fighter_select_buttons;
            bID = 2;
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(150, 30);
            caption = "Select Random 50";
            callback = dya_fighter_select_buttons;
            bID = 14;
        }
        with (zui_create(160, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(40, 30);
            caption = "100";
            callback = dya_fighter_select_buttons;
            bID = 15;
        }
        with (zui_create(205, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(40, 30);
            caption = "250";
            callback = dya_fighter_select_buttons;
            bID = 16;
        }
        with (zui_create(0, 0, obj_uiWindowCaption)) 
        {
            caption = "Character Selection";
            draggable = 0;

        }
    }
    
    with (zui_create(540, 10, obj_uiWindow, -1))
    {
        wID = "Arena Settings";
        callback  = dya_fighter_select_buttons;
        zui_set_size(250,226);
        zui_set_position(WS * .4,HS * .5 + 237);
        with (zui_create(0, 0, obj_uiWindowCaption)) 
        {
            caption = "Map Settings";
            draggable = 0;
            type = 1;
        }
        with (zui_create(125, 37, obj_uiLabel)) 
        {
            caption = "Seed: " +  string(random_get_seed());
            callback = dya_fighter_select_buttons;
            lID = "seed";
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Return To Title";
            callback = dya_fighter_select_buttons;
            bID = 0;
        }
        
        with (zui_create(5, __height - 175, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Begin Game";
            callback = dya_fighter_select_buttons;
            bID = 3;
        }
    }
}

