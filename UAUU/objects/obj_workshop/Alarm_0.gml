
createdItems = global.createdWorkshopItemsCount;
for(var i = 0;i < createdItems;i++)
{
    if(confirmedItems[i] == 0)
        steamDetails[i] = steam_ugc_request_item_details(string(round(global.createdWorkshopItems[i])), 60);
}
    
alarm[0] = 120;

