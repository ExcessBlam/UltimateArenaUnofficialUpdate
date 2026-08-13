
//debug
show_debug_message("Quick Match: fighter-select room created");


global.IDselected = -1;
global.GAME_SPEED = 12;
global.SAVE_SPEED = 12;
global.mapSelected = -1;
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
            callback = fighter_select_buttons;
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
            tooltip = "Non-selected fighters will be selected and vice versa.";
            bID = 0;
            listID = other.listID;
        }
        
        with (zui_create(159, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(96, 30);
            caption = "Clear";
            callback = selection_ui;
            tooltip = "Clears the fighter list so none are selected.";
            bID = 1;
            listID = other.listID;
        }
        
        with (zui_create(5, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(150, 30);
            caption = "Change Teams";
            callback = selection_ui;
            tooltip = "Changes the starting team of selected fighters.";
            bID = 2;
            listID = other.listID;
        }
        
        with (zui_create(159, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(96, 30);
            caption = "Clear Teams";
            tooltip = "Clears the fighter list so none start in a team."
            callback = selection_ui;
            bID = 3;
            listID = other.listID;
        }
    }
    
    create_window_mapeditor();
    
    with (zui_create(540, 10, obj_uiWindow, -1))
    {
        wID = "Selected Character";
        callback  = fighter_select_buttons;
        zui_set_size(250,200);
        zui_set_position(WS * .4,HS * .5 - 230);
        imgFrame = 0;
        //zui_set_position(WS * .4,floor(HS * .2));
        
        with (zui_create(5, __height - 105, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Search";
            callback = fighter_select_buttons;
            tooltip = "Search by text for fighters."
            bID = 17;
            
        }
        
        with (zui_create(5, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Select By Tag";
            callback = fighter_select_buttons;
            tooltip = "Select fighters with specific tags."
            bID = 2;
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(150, 30);
            caption = "Select Random 50";
            callback = fighter_select_buttons;
            tooltip = "Selects 50 random fighters from your library."
            bID = 14;
        }
        with (zui_create(160, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(40, 30);
            caption = "100";
            callback = fighter_select_buttons;
            tooltip = "Selects 100 random fighters from your library."
            bID = 15;
        }
        with (zui_create(205, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(40, 30);
            caption = "250";
            callback = fighter_select_buttons;
            tooltip = "Selects 250 random fighters from your library."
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
        callback  = fighter_select_buttons;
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
            callback = fighter_select_buttons;
            lID = "seed";
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Return To Title";
            callback = fighter_select_buttons;
            tooltip = "Return to the main menu."
            bID = 0;
        }
        
        with (zui_create(5, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Select Saved Map";
            callback = fighter_select_buttons;
            tooltip = "Select a map from your library."
            bID = 13;
        }
        with (zui_create(5, __height - 105, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Regenerate Map";
            callback = fighter_select_buttons;
            tooltip = "Randomly generates a new map."
            bID = 1;
        }
        with (zui_create(5, __height - 140, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Create From Seed";
            callback = fighter_select_buttons;
            tooltip = "Creates a map from a text seed.";
            bID = 8;
        }
        with (zui_create(5, __height - 175, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Begin Game";
            callback = fighter_select_buttons;
            tooltip = "Starts the game with the selected settings."
            bID = 3;
        }
    }
    
    with (zui_create(540, 10, obj_uiWindow, -1))
    {
        wID = "Arena Settings";
        callback  = fighter_select_buttons;
        zui_set_size(250,230);
        zui_set_position(WS * .4,HS * .5 );
        with (zui_create(0, 0, obj_uiWindowCaption)) 
        {
            caption = "Match Settings";
            draggable = 0;
            type = 1;

        }
                        
        with (zui_create(__width/2, 40, obj_uiLabel)) 
        {
            fcount = global.fighters;
            callback = fighter_select_buttons;
            lID = "fightercount";
        }
        with (zui_create(__width/2, 70, obj_uiLabel)) 
        {
            callback = fighter_select_buttons;
            lID = "gamespeed";
        }
        with (zui_create(__width/2 + 70, 70, obj_uiButton)) 
        {
            zui_set_anchor(.5,.5);
            zui_set_size(20, 20);
            caption = ">";
            callback = fighter_select_buttons;
            bID = 10;
        }
        with (zui_create(__width/2 - 70, 70, obj_uiButton)) 
        {
            zui_set_anchor(.5,.5);
            zui_set_size(20, 20);
            caption = "<";
            callback = fighter_select_buttons;
            bID = 9;
        }
        
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Arena Events On";
            global.arena_events = 1;
            type = 3;
            callback = fighter_select_buttons;
            tooltip = "Toggles whether or not random Arena Events can happen.";
            bID = 4;
        }
        
        with (zui_create(5, __height - 70, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            global.landmines = 1;
            caption = "Inital Landmines On";
            type = 3;
            callback = fighter_select_buttons;
            tooltip = "Toggles pre-placed landmines around the arena."
            bID = 5;
        }
        
        /*with (zui_create(5, __height - 105, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Custom Sounds On";
            global.custom_sounds = 1;
            type = 3;
            callback = fighter_select_buttons;
            bID = 6;
        }*/
        with (zui_create(5, __height - 105, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Teams On";
            global.fighterGroups = 1;
            type = 3;
            callback = fighter_select_buttons;
            tooltip = "Changes whether or not fighters can team up to form groups."
            bID = 12;
        }
        
        with (zui_create(5, __height - 140, obj_uiButton)) 
        {
            zui_set_anchor(0, 0);
            zui_set_size(240, 30);
            caption = "Custom Updates On";
            global.custom_updates = 1;
            type = 3;
            callback = fighter_select_buttons;
            tooltip = "Changes whether or not custom updates from characters will appear."
            bID = 7;
        }
    }
}

/* */
/*  */
