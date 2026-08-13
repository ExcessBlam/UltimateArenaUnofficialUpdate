global.VERSION = "6.2";

global.ENDLESS = 0;
global.SAVE_SPEED = 12;
global.loadingGame = 0;
global.saveFile = "";

global.TAGS = 0;
global.TAG_COUNT = 0;
global.TAG_LIST[0,0] = 0;

//For UAUU Development, disable steam features:
global.steam_features_enabled = false;


global.eventRadius = 100;
global.CREDITS = 0;
global.INSANE = 0;
global.FACEBOOK = 0;
global.TWITTER = 0;
global.GITHUB = 0;
global.DAYS = 0;
global.WILD_RIDE = 0;
global.LANDMINE_KILLS = 0;
global.update_count = 0;
global.kill_count = 0;
global.TIME_DAYS = 0;
global.gs = 2;
global.arenaShrink = 1;
global.uploadImage = -1;
global.SECTIONS = 59;
draw_set_circle_precision(64);

global.createdWorkshopItems = -1;
global.createdWorkshopItemsCount = 0;
global.__zui_mx = 0;
global.__zui_my = 0;

unset = true;

new_item = -1;

ini_open("settings.ini")
var v = ini_read_real("settings","version",1);
var ac = ini_read_real("settings","addcharacters",1);
var full = ini_read_real("settings","fullscreen",1);
ini_close();

window_set_fullscreen(full);

if(v < 4.1)
{
    file_delete("settings.ini");
    ini_open("settings.ini");
    ini_write_real("settings","version",global.VERSION);
    ini_write_real("settings","addcharacters",ac);
    ini_close();
}


initialize_workshop();

draw_set_font(font0);
if(directory_exists(working_directory + "characters"))
{
    //OLD FORMAT CONVERTER - I'm so sorry.
    var f = file_find_first(working_directory + "characters\\*.ini", 0);
    if(f != "")
    {
        //show_debug_message(working_directory + "characters\" + f);
        var a = file_text_open_read(working_directory + "characters\\" + f)
        var s = 0;
        var z = 0;
        s[0] = "";
        while(!file_text_eof(a))
        {
            s[z] = file_text_read_string(a);
            file_text_readln(a);
            z++;
        }
        file_text_close(a);
        
        var dir = string_extract(f,".",0)
        
        if(file_exists(working_directory + "characters\\" + dir + ".png"))
            var spr = sprite_add(working_directory + "characters\\" + dir + ".png",0,0,0,0,0);
        else
            var spr = sprite_duplicate(spr_defaultFighterImage);
        
        directory_create(working_directory + "characters\\" + dir);
        
        sprite_save(spr,0,working_directory + "characters\\" +dir + "\\" + dir + ".png");
        sprite_delete(spr);
        
        var a = file_text_open_write(working_directory + "characters\\" +dir + "\\" + dir + ".ini");
        for(i=0;i<z;i++)
        {
            file_text_write_string(a,s[i]);
            file_text_writeln(a);
        }
        
        file_text_close(a);
        
        file_delete(working_directory + "characters\\" + f);
    }
    
    var f = file_find_next();
    while(f != "")
    {
        //show_debug_message(working_directory + "characters\" + f);
        var a = file_text_open_read(working_directory + "characters\\" + f)
        var s = 0;
        var z = 0;
        s[0] = "";
        while(!file_text_eof(a))
        {
            s[z] = file_text_read_string(a);
            file_text_readln(a);
            z++;
        }
        file_text_close(a);
        
        var dir = string_extract(f,".",0)
        
        if(file_exists(working_directory + "characters\\" + dir + ".png"))
            var spr = sprite_add(working_directory + "characters\\" + dir + ".png",0,0,0,0,0);
        else
            var spr = sprite_duplicate(spr_defaultFighterImage);
        
        directory_create(working_directory + "characters\\" + dir);
        
        sprite_save(spr,0,working_directory + "characters\\" +dir + "\\" + dir + ".png");
        sprite_delete(spr);
        
        var a = file_text_open_write(working_directory + "characters\\" +dir + "\\" + dir + ".ini");
        for(i=0;i<z;i++)
        {
            file_text_write_string(a,s[i]);
            file_text_writeln(a);
        }
        
        file_text_close(a);
        
        file_delete(working_directory + "characters\\" + f);
        var f = file_find_next();
    }
    file_find_close();
    
    global.cIMAGES = 0;
    initialize_characters();
}
else
{
    global.cIMAGES = 0;
    directory_create("characters");
    add_default_characters();
    initialize_characters();
}

if(directory_exists(working_directory + "events"))
{
    //OLD FORMAT CONVERTER
    var f = file_find_first(working_directory + "events\\*.ini", 0);
    if(f != "")
    {
        //show_debug_message(working_directory + "events\" + f);
        var a = file_text_open_read(working_directory + "events\\" + f)
        var s = 0;
        var z = 0;
        s[0] = "";
        while(!file_text_eof(a))
        {
            s[z] = file_text_read_string(a);
            file_text_readln(a);
            z++;
        }
        file_text_close(a);
        
        var dir = string_extract(f,".",0)
        directory_create(working_directory + "events\\" + dir);
        
        var a = file_text_open_write(working_directory + "events\\" +dir + "\\" + dir + ".ini");
        for(i=0;i<z;i++)
        {
            file_text_write_string(a,s[i]);
            file_text_writeln(a);
        }
        
        file_text_close(a);
        
        file_delete(working_directory + "events\\" + f);
    }
    
    var f = file_find_next();
    while(f != "")
    {
        //show_debug_message(working_directory + "events\" + f);
        var a = file_text_open_read(working_directory + "events\\" + f)
        var s = 0;
        var z = 0;
        s[0] = "";
        while(!file_text_eof(a))
        {
            s[z] = file_text_read_string(a);
            file_text_readln(a);
            z++;
        }
        file_text_close(a);
        
        var dir = string_extract(f,".",0)
        directory_create(working_directory + "events\\" + dir);
        
        var a = file_text_open_write(working_directory + "events\\" +dir + "\\" + dir + ".ini");
        for(i=0;i<z;i++)
        {
            file_text_write_string(a,s[i]);
            file_text_writeln(a);
        }
        
        file_text_close(a);
        
        file_delete(working_directory + "events\\" + f);
        var f = file_find_next();
    }
    file_find_close();
    initialize_events();
}
else
{
    directory_create("events");
    add_default_events();
    initialize_events();

}

if(directory_exists(working_directory + "maps"))
{
    initialize_maps();
}
else
{
    directory_create("maps");
    add_default_maps();
    initialize_maps();
}

if(directory_exists(working_directory + "texts"))
{
    initialize_texts();
}
else
{
    directory_create("texts");
    initialize_texts();
}

randomize();
global.seed = random_get_seed();

global.mapsurf = 0;
global.heightsurf = 0;
global.bck_minimap = -1;


global.boxColor = 0;
global.GAMETYPE = 0;
ini_open("settings.ini");
global.vsync = ini_read_real("settings","vsync",0);

var v = ini_read_real("settings","version",1);
var e = ini_read_real("settings","addcharacters",1);
if(v < real(global.VERSION))
{
    if(e == 1)
    {
        ini_write_real("settings","version",real(global.VERSION));
        add_default_events();
        add_default_characters();
    }
}
ini_close();

ini_open("workshop.ini");
var co = ini_read_real("info","total",0);
for(var i = 0;i < co;i++)
    workshop_add_created_item(ini_read_string("created","c"+string(i),-1));
ini_close();

application_surface_draw_enable(0);
room_goto_next();



global.soundtrack[0] = 0;
directory = 0;
directory[0] = "";
totalMusic = initialize_files("soundtrack");

for(var i=0;i<totalMusic;i++)
{
    global.soundtrack[i] = working_directory+"soundtrack\\" + directory[i];
    global.soundtracknames[i] = directory[i];
}

totalMusic -= 1;
if(totalMusic > 0)
{
    randomize();
    currentTrack = irandom(totalMusic);
    music = audio_create_stream(global.soundtrack[currentTrack]);
    audio_play_sound(music,0,0);
    
    yp = 0;
    ypG = true;
    ypWait = 60;
}

