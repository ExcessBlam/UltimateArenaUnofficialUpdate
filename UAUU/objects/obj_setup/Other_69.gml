var event_id = async_load[? "id"];

if(event_id == new_item)
{
    var type = async_load[? "event_type"];
    
    if(type == "ugc_create_item")
    {
        //I'm just going to pray that this continues working.
        if(room == rm_workshop)
        {
            global.workshopID = async_load[? "published_file_id"];
            
            var app_id = steam_get_app_id();
            updateHandle = steam_ugc_start_item_update(app_id, global.workshopID);
            
            steam_ugc_set_item_title(updateHandle, "Empty Workshop Fighter" );
            steam_ugc_set_item_description( updateHandle, "Use the Steam Workshop tool to upload a fighter");
            steam_ugc_set_item_visibility(updateHandle, ugc_visibility_private);
            
            var tagArray;
            tagArray[0] = "Character";
            
            steam_ugc_set_item_tags(updateHandle, tagArray);
            requestId = steam_ugc_submit_item_update(updateHandle, "Initial Character File");
            
            workshop_add_created_item(global.workshopID);
            ini_open("workshop.ini");
            var co = ini_read_real("info","total",0);
            ini_write_string("created","c"+string(co),string(global.workshopID));
            ini_write_real("info","total",co+1);
            ini_close();
            
            with (obj_uiMain) 
            {
                var _black = zui_create(0, 0, obj_uiBlack, -1000);
                with (zui_create(__width * 0.5, __height * 0.5, obj_uiWindow, -1001)) 
                {
                    zui_set_size(256, 112);   
                    black = _black;
                    with (zui_create(zui_get_width() * 0.5, zui_get_height() * 0.5 - 8, obj_uiLabel))
                        caption = "Recieving Info From Steam##This usually takes about 30 seconds...";
                }
            }
            
            alarm[0] = 1800;
        }
        else if(room == rm_eventedit)
        {
            global.workshopID = async_load[? "published_file_id"];
            workshopName = global.charname;
            ini_open(working_directory + "events\\" + workshopName + "\\" + workshopName + ".ini");
            ini_write_real("event","workshopID",global.workshopID);
            ini_close();
            
            var app_id = steam_get_app_id();
            updateHandle = steam_ugc_start_item_update(app_id, global.workshopID);
            
            steam_ugc_set_item_title(updateHandle, workshopName );
            steam_ugc_set_item_description( updateHandle, "Adds " + workshopName + " event to Ultimate Arena");
            steam_ugc_set_item_visibility(updateHandle, ugc_visibility_public);
            
            var tagArray;
            tagArray[0] = "Event";
            
            steam_ugc_set_item_tags(updateHandle, tagArray);
            steam_ugc_set_item_preview(updateHandle, working_directory + "events\\" + workshopName + "\\" + workshopName + ".png");
            steam_ugc_set_item_content(updateHandle, working_directory + "events\\" + workshopName + "\\");
            
            requestId = steam_ugc_submit_item_update(updateHandle, "Version " + string(global.charVersion));
        }
        else if(room == rm_mapedit)
        {
            global.workshopID = async_load[? "published_file_id"];
            workshopName = global.charname;
            ini_open(working_directory + "maps\\" + workshopName + "\\" + workshopName + ".ini");
            ini_write_real("map","workshopID",global.workshopID);
            ini_close();
            
            var app_id = steam_get_app_id();
            updateHandle = steam_ugc_start_item_update(app_id, global.workshopID);
            
            steam_ugc_set_item_title(updateHandle, workshopName );
            steam_ugc_set_item_description( updateHandle, "Adds " + workshopName + " map to Ultimate Arena");
            steam_ugc_set_item_visibility(updateHandle, ugc_visibility_public);
            
            var tagArray;
            tagArray[0] = "Map";
            
            steam_ugc_set_item_tags(updateHandle, tagArray);
            
            if(file_exists(working_directory+"maps\\"+workshopName+"\\"+workshopName+"overlay.png"))
                steam_ugc_set_item_preview(updateHandle, working_directory+"maps\\"+workshopName+"\\"+workshopName+"overlay.png");
            else
                steam_ugc_set_item_preview(updateHandle, working_directory + "maps\\" + workshopName + "\\" + workshopName + ".png");
                    
            steam_ugc_set_item_content(updateHandle, working_directory + "maps\\" + workshopName + "\\");
            requestId = steam_ugc_submit_item_update(updateHandle, "Version " + string(global.charVersion));
        }
        else if(room == rm_textedit)
        {
            global.workshopID = async_load[? "published_file_id"];
            workshopName = global.charname;
            
            ini_open(working_directory + "texts\\" + workshopName + "\\" + workshopName + ".ini");
            ini_write_real("text","workshopID",global.workshopID);
            ini_close();
            
            var ename = workshopName;
            
            if(global.uploadImage == -1)
            {
                var tempSprite = sprite_duplicate(spr_workshopUpdatesItem);
                sprite_save(tempSprite,0,working_directory + "texts\\" + ename+ "\\" + ename + ".png");
                sprite_delete(tempSprite);
            }
            else
            {
                sprite_save(global.uploadImage,0,working_directory + "texts\\" + ename+ "\\" + ename + ".png");
            }
            
            
            var app_id = steam_get_app_id();
            updateHandle = steam_ugc_start_item_update(app_id, global.workshopID);
            
            steam_ugc_set_item_title(updateHandle, workshopName );
            steam_ugc_set_item_description( updateHandle, "Adds " + workshopName + " update file to Ultimate Arena");
            steam_ugc_set_item_visibility(updateHandle, ugc_visibility_public);
            
            var tagArray;
            tagArray[0] = "Update";
            
            steam_ugc_set_item_tags(updateHandle, tagArray);
            steam_ugc_set_item_preview(updateHandle, working_directory + "texts\\" + workshopName + "\\" + workshopName + ".png");
            steam_ugc_set_item_content(updateHandle, working_directory + "texts\\" + workshopName + "\\");
                    
            requestId = steam_ugc_submit_item_update(updateHandle, "Version " + string(global.charVersion));
        }
    }
}

