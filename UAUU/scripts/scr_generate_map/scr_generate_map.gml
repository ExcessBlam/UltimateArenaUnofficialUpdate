/// @description scr_generate_map(width,height,featuresize,waterlevel,mountainlevel,beachsize,seamless)
/// @param width
/// @param height
/// @param featuresize
/// @param waterlevel
/// @param mountainlevel
/// @param beachsize
/// @param seamless
function scr_generate_map(argument0, argument1, argument2, argument3, argument4, argument5) {
	/* Main script to generate a map
	 *
	 * Arguments:
	 * 0: size of the map
	 * 1: featuresize
	 * 2: the waterlevel
	 * 3: the size of the beaches
	 *
	 * Returns nothing
	 *
	 */
	width         = argument0;
	height        = argument0;
	featuresize   = argument1;
	waterlevel    = argument2;
	mountainlevel = argument3;
	beachsize     = argument4;
	seamless      = argument5;
	mountainlevel = .02;

	var totaltrees = 30;
	global.trees = 0;
	var totalwood = 10;
	global.wood = 0;
	var totalrope = 5;
	global.rope = 0;
	var totalstone = 5;
	global.stone = 0;

	// create heightmap
	for (var i = 0; i < width; i += featuresize) 
	{
	    for (var j = 0; j < height; j += featuresize) 
	    {
	        scr_set_sample(i, j, random_range(-1, 1));
	    }
	}

	// build map
	var samplesize = featuresize;
	var scale = 1.0;
	while (samplesize > 1) 
	{
	    scr_diamond_square(samplesize, scale);
	    samplesize /= 2;
	    scale /= 2.0;
	}
    
	// set tiles (Here you can add the tiles/terrains you want in the map)
	global.grid = grid;
	for (var i = 0; i < width; i += 1) 
	{
	    for (var j = 0; j < height; j += 1) 
	    {
	        // tiles
	        if (scr_sample(i,j) > mountainlevel)
	            global.grid[i,j] = 3; // mountain
	        else if (scr_sample(i,j) > waterlevel)
	            global.grid[i,j] = 2; // grass
	        else if (scr_sample(i,j) > waterlevel - beachsize)
	            global.grid[i,j] = 1; // sand
	        else
	            global.grid[i,j] = 0; // water
	    }
	}

	// create minimap surface
	var surf = surface_create(512, 512);
	surface_set_target(surf);

	var green  = make_color_rgb( 96, 110, 55);
	var blue   = make_color_rgb( 52, 76,139);
	var yellow = make_color_rgb(222, 196,104);
	var brown1 = make_color_rgb(113, 107, 97);
	var brown2 = make_color_rgb(84, 68, 48);
	var brown3 = make_color_rgb( 74,  90, 48);
	var map_tile_size = (512 / width);

	// Draw the minimap directly from the generated terrain grid.
	for (var i = 0; i < width; i += 1)
	{
	    for (var j = 0; j < height; j += 1)
	    {
	        switch (global.grid[i, j])
	        {
	            case 0: // water
	                draw_set_color(blue);
	                break;

	            case 1: // sand
	                draw_set_color(yellow);
	                break;

	            case 2: // grass
	                draw_set_color(green);
	                break;

	            case 3: // mountain
	                draw_set_color(brown2);
	                break;

	            default: // defensive fallback: visible error colour, not white
	                draw_set_color(c_fuchsia);
	                break;
	        }

	        draw_rectangle(
	            i * map_tile_size,
	            j * map_tile_size,
	            (i + 1) * map_tile_size,
	            (j + 1) * map_tile_size,
	            false
	        );
	    }
	}

	// create the minimap background 
	if(background_exists(global.bck_minimap))
	    background_delete(global.bck_minimap);
	global.bck_minimap = background_create_from_surface(surf, 0, 0, 512, 512, 0, 0);

	// Place resources from the terrain grid, not from surface pixels.
	// This avoids slow surface reads and guarantees map generation terminates.

	// Trees: grass tiles only (terrain type 2).
	var tree_attempts = 0;
	var tree_max_attempts = 4096;
	while (global.trees < totaltrees && tree_attempts < tree_max_attempts)
	{
	    var tile_x = irandom(width - 1);
	    var tile_y = irandom(height - 1);

	    if (global.grid[tile_x, tile_y] == 2)
	    {
	        global.treeloc[global.trees, 0] = tile_x * map_tile_size;
	        global.treeloc[global.trees, 1] = tile_y * map_tile_size;
	        global.trees++;
	    }

	    tree_attempts++;
	}

	// Wood: any non-water tile.
	var wood_attempts = 0;
	var wood_max_attempts = 4096;
	while (global.wood < totalwood && wood_attempts < wood_max_attempts)
	{
	    var tile_x = irandom(width - 1);
	    var tile_y = irandom(height - 1);

	    if (global.grid[tile_x, tile_y] != 0)
	    {
	        global.woodloc[global.wood, 0] = tile_x * map_tile_size;
	        global.woodloc[global.wood, 1] = tile_y * map_tile_size;
	        global.wood++;
	    }

	    wood_attempts++;
	}

	// Rope: any non-water tile.
	var rope_attempts = 0;
	var rope_max_attempts = 4096;
	while (global.rope < totalrope && rope_attempts < rope_max_attempts)
	{
	    var tile_x = irandom(width - 1);
	    var tile_y = irandom(height - 1);

	    if (global.grid[tile_x, tile_y] != 0)
	    {
	        global.ropeloc[global.rope, 0] = tile_x * map_tile_size;
	        global.ropeloc[global.rope, 1] = tile_y * map_tile_size;
	        global.rope++;
	    }

	    rope_attempts++;
	}

	// Stone: any non-water tile.
	var stone_attempts = 0;
	var stone_max_attempts = 4096;
	while (global.stone < totalstone && stone_attempts < stone_max_attempts)
	{
	    var tile_x = irandom(width - 1);
	    var tile_y = irandom(height - 1);

	    if (global.grid[tile_x, tile_y] != 0)
	    {
	        global.stoneloc[global.stone, 0] = tile_x * map_tile_size;
	        global.stoneloc[global.stone, 1] = tile_y * map_tile_size;
	        global.stone++;
	    }

	    stone_attempts++;
	}

	surface_reset_target();
	if(surface_exists(global.mapsurf))
	    surface_free(global.mapsurf);
	global.mapsurf = surf;

	//Heightmap
	var surf2 = surface_create(512, 512);
	surface_set_target(surf2);

	var green  = make_color_rgb( 69, 157, 69);
	var blue   = make_color_rgb( 48, 102,201);
	var yellow = make_color_rgb(222, 196,104);
	var brown1 = make_color_rgb(164, 141, 60);
	var brown2 = make_color_rgb(130, 112, 48);
	var brown3 = make_color_rgb( 94,  80, 34);
	var map_tile_size = (512 / width);

	// give each terrain a unique color in the minimap
	for (var i = 0; i < width; i += 1) {
	  for (var j = 0; j < height; j += 1) {
	    var point = scr_sample(i,j);
	    //show_debug_message(string((point+1)*50));
	    draw_set_color(make_color_hsv(0,0,clamp(((point+.6)*(point+.5)*50),0,255)));

	    if (point > mountainlevel + 0.4) {
	      //draw_set_color(brown1);
	    } else if (point > mountainlevel + 0.2) {
	      //draw_set_color(brown2);
	    } else if (point > mountainlevel) {
	      //draw_set_color(brown3);
	    } else if (point > waterlevel) {
	      //draw_set_color(green);
	    } else if (point > (waterlevel - beachsize)) {
	      //draw_set_color(yellow);
	    } else {
	      draw_set_color(c_black);
	    }
	    draw_rectangle(i * map_tile_size, j * map_tile_size, (i + 1) * map_tile_size, (j + 1) * map_tile_size, false);
	  }
	}
	surface_reset_target();
	global.heightsurf = surf2;



}
