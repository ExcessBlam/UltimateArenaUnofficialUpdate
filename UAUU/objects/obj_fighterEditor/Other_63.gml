if (ds_map_find_value(async_load, "status"))
{
    if (ds_map_find_value(async_load, "result") != "")
    {
        global.TAGS[global.TAG_COUNT]=ds_map_find_value(async_load, "result");
        global.TAG_LIST[global.TAG_COUNT,0] = global.IDselected;
        global.TAG_COUNT++;
        ini_open(global.fNAME[global.IDselected]);
        var prevtag = ini_read_string("character","tags","");
        if(prevtag!= "")
            ini_write_string("character","tags",prevtag+","+global.TAGS[global.TAG_COUNT-1]);
        else
            ini_write_string("character","tags",global.TAGS[global.TAG_COUNT-1]);
        ini_close();
        initialize_characters();
        with(obj_uiListbox){
            if(listID == 1){
                initialize_listbox(global.TAGS);
                selected=0;
                for(var i=0; i<global.TAG_COUNT; i++){
                    selected[i] = 1;
                    for(var j=0; j<array_length_2d(global.TAG_LIST,i); j++){
                        if(global.TAG_LIST[i,j] == global.IDselected){
                            selected[i] = 0;
                            break;
                        }
                    }
                }
            }
        }
        /*with(obj_uiWindow)
            if(wID = "Phrase Editor")
                text = keyboard_string+": '" + ds_map_find_value(async_load, "result") + "'";*/
    }
}


/* */
/*  */
