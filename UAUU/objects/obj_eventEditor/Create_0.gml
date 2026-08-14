global.copyProtection = 0;
global.IDselected = -1;

eventInfo[0] = "NAME";
eventInfo[1] = "DESCRIPTION";
eventInfo[2] = 0;
    
with(zui_main())
{
    with(zui_create(0, 0, obj_uiWindow))
    {
        zui_set_anchor(0, 0);
        zui_set_size(260, window_get_height());
        zui_set_position(0, 0);
        wID = "Event List";
        with(zui_create(0, 0, obj_uiWindowCaption))
            caption = "Events (Click to edit)";
            
        with(zui_create(0, 24, obj_uiListbox))
        {
            zui_set_anchor(0, 0);
            zui_set_size(window_get_width()/5, window_get_height()-64);
            callback = eventedit_ui;
            initialize_listbox(global.eNAME,0,global.EVENT_COUNT-1);
            with(zui_create(0, 0, obj_uiListboxScroll)){}
        }
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(120, 30);
            caption = "Delete Event";
            callback = eventedit_ui;
            bID = 1;
            type = 2;
        }
        
        with (zui_create(__width - 129, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(124, 30);
            caption = "Go Back";
            callback = eventedit_ui;
            bID = 0;
        }
        
    }
    create_window_eventedit();
    
}

