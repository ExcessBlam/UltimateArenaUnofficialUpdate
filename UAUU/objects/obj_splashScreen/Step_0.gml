if (order == 0)
{
alpha1+=.025;
    if(alpha1 == 1)
        order++;
}
else if (order == 1)
{
wait-=1
    if(wait == 0)
    {
        order++;
        wait = 50;
    }
}
else if (order == 2)
{
alpha1-=.025;
    if(alpha1 == 0)
        order++;
}
else if (order == 3)
{
alpha2+=.025;
    if(alpha2 == 1)
        order++;
}
else if (order == 4)
{
wait-=1
    if(wait == 0)
    {
        order++;
        wait = 60;
    }
}
else if (order == 5)
{
alpha2-=.025;
    if(alpha2 == 0)
    {
        var c = instance_create(0,0,obj_roomTransition);
        c.gotoroom = rm_title;
    }
}

