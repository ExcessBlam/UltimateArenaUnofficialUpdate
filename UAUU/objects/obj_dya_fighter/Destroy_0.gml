if(bypass)
    exit;


if(touched)
{
    global.kill_count++;
    update_create(update_get_text("dya_kill",fighterID),fighterID,1);
}
instance_create(x,y,obj_explosion);

