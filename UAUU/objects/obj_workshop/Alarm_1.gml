global.createdWorkshopItemsCount = 0;

initialize_characters();

ini_open("workshop.ini");
var co = ini_read_real("info","total",0);
for(var i = 0;i < co;i++)
    workshop_add_created_item(ini_read_string("created","c"+string(i),-1));
ini_close();

room_restart();

