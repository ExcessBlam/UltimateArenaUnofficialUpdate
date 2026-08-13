

if(__y < 24 || __y > 720)
{
    __visible = 0;
}
else
{
    __visible = 1;
}

if(strCut)
{
    var c = 0;
    while(string_width(string_hash_to_newline(name)) > 260)
    {
        name = string_delete(name,string_length(name),1);
        c = 1;
    }
    if(c)
        name += "..."
    strCut = 0;
}

