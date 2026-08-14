/// @description Character Upload

workshopName = global.charname;

vis = 2;
with(obj_uiCheckbox)
{
    if(bID == 1)
        if(value == 1)
        {
            vis = cID;
            show_debug_message("VIS: " + string(vis));   
        }
    
}


var app_id = steam_get_app_id();
updateHandle = steam_ugc_start_item_update(app_id, global.workshopID);

ini_open(working_directory + "characters\\" + workshopName + "\\" + workshopName + ".ini");
ini_write_string("debug","time",date_datetime_string(date_current_datetime()));
ini_close();

steam_ugc_set_item_title(updateHandle, workshopName );

if(workshopDesc == "Use the Steam Workshop tool to upload a fighter")
    steam_ugc_set_item_description(updateHandle,"Adds fighter " + workshopName + " to your Ultimate Arena collection");

//if(vis == 0)
    steam_ugc_set_item_visibility(updateHandle, ugc_visibility_public);
//if(vis == 1)
    //steam_ugc_set_item_visibility(updateHandle, ugc_visibility_friends_only);
//if(vis == 2)
    //steam_ugc_set_item_visibility(updateHandle, ugc_visibility_private);
    
steam_ugc_set_item_preview(updateHandle, working_directory + "characters\\" + workshopName + "\\" + workshopName + ".png");
steam_ugc_set_item_content(updateHandle, working_directory + "characters\\" + workshopName + "\\");

requestId = steam_ugc_submit_item_update(updateHandle, "Version " + date_datetime_string(date_current_datetime()));

