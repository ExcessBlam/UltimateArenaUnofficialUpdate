if (room != gotoroom)
{
    if (fade < 1)
    {
        fade += .05;
    }
    else 
    {
        room_goto(gotoroom);
    }
}
else
{
    if (fade > 0)
    {
        fade -= .05;
    }
    else
    {
        instance_destroy();
    }
}

