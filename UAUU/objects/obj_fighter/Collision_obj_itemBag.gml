var check = 0;

if(INV[4] == 0 && other.INV[4]>0)
{
    wspearid = other.wspearid;
    wspearid.owner = id;
}
if(INV[5] == 0 && other.INV[5]>0)
{
    sspearid = other.sspearid;
    sspearid.owner = id;
}
if(INV[6] == 0 && other.INV[6]>0)
{
    wbowid = other.wbowid;
    wbowid.owner = id;
}
if(INV[7] == 0 && other.INV[7]>0)
{
    sbowid = other.sbowid;
    sbowid.owner = id;
}
    
for(i=0;i<20;i++)
{
    if(i = 4 || i = 5 || i = 6 || i = 7)
    {
        if(INV[i]+other.INV[i] > 1)
        {
            INV[i] = 1;
            other.INV[i] = INV[i]+other.INV[i]-1;
            check = 1;
        }
    }
    else if(INV[i]+other.INV[i] > 3)
    {
        INV[i] = 3;
        other.INV[i] = INV[i]+other.INV[i]-3;
        check = 1;
    }
    else
        INV[i]+=other.INV[i];
}

if(check == 0)
{
    with(other)
        instance_destroy();
}

