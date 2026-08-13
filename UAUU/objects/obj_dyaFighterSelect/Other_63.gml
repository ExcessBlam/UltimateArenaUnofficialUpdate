var i_d = ds_map_find_value(async_load, "id");

if ds_map_find_value(async_load, "status")
{
    global.seed = ds_map_find_value(async_load, "value");
    regen = 2;
}


