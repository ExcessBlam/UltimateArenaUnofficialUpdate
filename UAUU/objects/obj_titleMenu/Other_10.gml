with(obj_uiButton)
    zui_destroy();
    
var isSettingsOpen = false;
    
with(obj_uiWindow)
{
    if(wID == "Settings")
        isSettingsOpen = true;
    zui_destroy();
}
    
if(isSettingsOpen)
    create_window_settings();


alarm[0] = 2;

