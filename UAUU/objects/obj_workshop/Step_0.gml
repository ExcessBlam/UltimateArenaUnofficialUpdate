if(mouse_wheel_up())
{
    if(cursorIndex > 0)
    {
        cursorIndex--;
        with(obj_uiWorkshopItem)
            __y+=120;
    }
}
if(mouse_wheel_down())
{
    
    if(cursorIndex < itemCount - 4)
    {
        cursorIndex++;
        with(obj_uiWorkshopItem)
            __y-=120;
    }
}

if(global.IDselected == -1)
{
    with(obj_uiButton)
        if(bID == 3)
            zui_set_enabled(0);
}
else
{
    with(obj_uiButton)
        if(bID == 3)
            zui_set_enabled(1); 
}

