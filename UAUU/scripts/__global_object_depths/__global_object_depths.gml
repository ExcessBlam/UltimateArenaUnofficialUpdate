function __global_object_depths() {
	// Initialise the global array that allows the lookup of the depth of a given object
	// GM2.0 does not have a depth on objects so on import from 1.x a global array is created
	// NOTE: MacroExpansion is used to insert the array initialisation at import time
	gml_pragma( "global", "__global_object_depths()");

	// insert the generated arrays here
	global.__objectDepths[0] = 0; // obj_setup
	global.__objectDepths[1] = 0; // obj_splashScreen
	global.__objectDepths[2] = 10000; // obj_backgroundAnimation
	global.__objectDepths[3] = 50; // obj_titleMenu
	global.__objectDepths[4] = 0; // obj_fighterSelect
	global.__objectDepths[5] = 0; // obj_dyaFighterSelect
	global.__objectDepths[6] = 0; // obj_fighterEditor
	global.__objectDepths[7] = 0; // obj_eventEditor
	global.__objectDepths[8] = 0; // obj_mapEditor
	global.__objectDepths[9] = 0; // obj_textEditor
	global.__objectDepths[10] = -10000; // obj_roomTransition
	global.__objectDepths[11] = 0; // obj_workshop
	global.__objectDepths[12] = 727379968; // obj_tooltip
	global.__objectDepths[13] = 0; // obj_tree
	global.__objectDepths[14] = 0; // obj_itemBag
	global.__objectDepths[15] = -40; // obj_winScreen
	global.__objectDepths[16] = -2; // obj_scrollingText
	global.__objectDepths[17] = 0; // obj_landmine
	global.__objectDepths[18] = -51; // obj_fighterStats
	global.__objectDepths[19] = -1; // obj_sideMenu
	global.__objectDepths[20] = 0; // obj_hoverStats
	global.__objectDepths[21] = 0; // obj_arenaEvent
	global.__objectDepths[22] = 100; // obj_deathSign
	global.__objectDepths[23] = -101; // obj_arenaController
	global.__objectDepths[24] = 0; // obj_fighter
	global.__objectDepths[25] = 0; // obj_updateBox
	global.__objectDepths[26] = 0; // obj_explosion
	global.__objectDepths[27] = -1000; // obj_placeItem
	global.__objectDepths[28] = -1000; // obj_moveFighter
	global.__objectDepths[29] = 0; // obj_wood
	global.__objectDepths[30] = 0; // obj_rope
	global.__objectDepths[31] = 0; // obj_stone
	global.__objectDepths[32] = 0; // obj_woodSpear
	global.__objectDepths[33] = 0; // obj_steelSpear
	global.__objectDepths[34] = 0; // obj_woodBow
	global.__objectDepths[35] = 0; // obj_steelBow
	global.__objectDepths[36] = 0; // obj_popup
	global.__objectDepths[37] = 0; // obj_deadLocation
	global.__objectDepths[38] = 0; // obj_trap
	global.__objectDepths[39] = 0; // obj_arenaShrink
	global.__objectDepths[40] = 0; // obj_uiMain
	global.__objectDepths[41] = 0; // obj_uiDummy
	global.__objectDepths[42] = 0; // obj_uiWindow
	global.__objectDepths[43] = 0; // obj_uiWindowCaption
	global.__objectDepths[44] = 0; // obj_uiButton
	global.__objectDepths[45] = 0; // obj_uiImageButton
	global.__objectDepths[46] = 0; // obj_uiExitButton
	global.__objectDepths[47] = 0; // obj_uiListboxScroll
	global.__objectDepths[48] = 0; // obj_uiListbox
	global.__objectDepths[49] = 0; // obj_uiSlider
	global.__objectDepths[50] = 0; // obj_uiLabel
	global.__objectDepths[51] = 0; // obj_uiImage
	global.__objectDepths[52] = 0; // obj_uiCrop
	global.__objectDepths[53] = 0; // obj_uiCheckbox
	global.__objectDepths[54] = 0; // obj_uiBlack
	global.__objectDepths[55] = 0; // obj_uiField
	global.__objectDepths[56] = 0; // obj_uiMultiField
	global.__objectDepths[57] = 0; // obj_uiWorkshopItem
	global.__objectDepths[58] = 0; // obj_uiSliderCell
	global.__objectDepths[59] = 0; // obj_dya
	global.__objectDepths[60] = 0; // obj_dya_fighter
	global.__objectDepths[61] = 0; // obj_dya_hoverStats
	global.__objectDepths[62] = 0; // obj_maptest
	global.__objectDepths[63] = 10; // obj_mapcamera


	global.__objectNames[0] = "obj_setup";
	global.__objectNames[1] = "obj_splashScreen";
	global.__objectNames[2] = "obj_backgroundAnimation";
	global.__objectNames[3] = "obj_titleMenu";
	global.__objectNames[4] = "obj_fighterSelect";
	global.__objectNames[5] = "obj_dyaFighterSelect";
	global.__objectNames[6] = "obj_fighterEditor";
	global.__objectNames[7] = "obj_eventEditor";
	global.__objectNames[8] = "obj_mapEditor";
	global.__objectNames[9] = "obj_textEditor";
	global.__objectNames[10] = "obj_roomTransition";
	global.__objectNames[11] = "obj_workshop";
	global.__objectNames[12] = "obj_tooltip";
	global.__objectNames[13] = "obj_tree";
	global.__objectNames[14] = "obj_itemBag";
	global.__objectNames[15] = "obj_winScreen";
	global.__objectNames[16] = "obj_scrollingText";
	global.__objectNames[17] = "obj_landmine";
	global.__objectNames[18] = "obj_fighterStats";
	global.__objectNames[19] = "obj_sideMenu";
	global.__objectNames[20] = "obj_hoverStats";
	global.__objectNames[21] = "obj_arenaEvent";
	global.__objectNames[22] = "obj_deathSign";
	global.__objectNames[23] = "obj_arenaController";
	global.__objectNames[24] = "obj_fighter";
	global.__objectNames[25] = "obj_updateBox";
	global.__objectNames[26] = "obj_explosion";
	global.__objectNames[27] = "obj_placeItem";
	global.__objectNames[28] = "obj_moveFighter";
	global.__objectNames[29] = "obj_wood";
	global.__objectNames[30] = "obj_rope";
	global.__objectNames[31] = "obj_stone";
	global.__objectNames[32] = "obj_woodSpear";
	global.__objectNames[33] = "obj_steelSpear";
	global.__objectNames[34] = "obj_woodBow";
	global.__objectNames[35] = "obj_steelBow";
	global.__objectNames[36] = "obj_popup";
	global.__objectNames[37] = "obj_deadLocation";
	global.__objectNames[38] = "obj_trap";
	global.__objectNames[39] = "obj_arenaShrink";
	global.__objectNames[40] = "obj_uiMain";
	global.__objectNames[41] = "obj_uiDummy";
	global.__objectNames[42] = "obj_uiWindow";
	global.__objectNames[43] = "obj_uiWindowCaption";
	global.__objectNames[44] = "obj_uiButton";
	global.__objectNames[45] = "obj_uiImageButton";
	global.__objectNames[46] = "obj_uiExitButton";
	global.__objectNames[47] = "obj_uiListboxScroll";
	global.__objectNames[48] = "obj_uiListbox";
	global.__objectNames[49] = "obj_uiSlider";
	global.__objectNames[50] = "obj_uiLabel";
	global.__objectNames[51] = "obj_uiImage";
	global.__objectNames[52] = "obj_uiCrop";
	global.__objectNames[53] = "obj_uiCheckbox";
	global.__objectNames[54] = "obj_uiBlack";
	global.__objectNames[55] = "obj_uiField";
	global.__objectNames[56] = "obj_uiMultiField";
	global.__objectNames[57] = "obj_uiWorkshopItem";
	global.__objectNames[58] = "obj_uiSliderCell";
	global.__objectNames[59] = "obj_dya";
	global.__objectNames[60] = "obj_dya_fighter";
	global.__objectNames[61] = "obj_dya_hoverStats";
	global.__objectNames[62] = "obj_maptest";
	global.__objectNames[63] = "obj_mapcamera";


	// create another array that has the correct entries
	var len = array_length_1d(global.__objectDepths);
	global.__objectID2Depth = [];
	for( var i=0; i<len; ++i ) {
		var objID = asset_get_index( global.__objectNames[i] );
		if (objID >= 0) {
			global.__objectID2Depth[ objID ] = global.__objectDepths[i];
		} // end if
	} // end for


}
