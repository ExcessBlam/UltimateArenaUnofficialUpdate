/// @description zui_x_child_compare(id0,id1) *
/// @param id0
/// @param id1

// updated for v26, import n update

function zui_x_child_compare(argument0, argument1) {
	var child0 = __child[argument0];
	var child1 = __child[argument1];

	var depth0 = variable_instance_get(child0, "depth");
	var depth1 = variable_instance_get(child1, "depth");

	if (depth1 == depth0)
	{
	    return argument0 - argument1;
	}
	else
	{
	    return depth1 - depth0;
	}


}
