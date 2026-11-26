extends "res://ui/menus/shop/base_shop.gd"

const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused

func _input(event: InputEvent) -> void:
    for player_index in RunData.get_player_count():
	    var shop_item = _focused_shop_item[player_index];
		
	    if shop_item == null:
	        return;
		
	    var scroll_container = shop_item._item_description._scroll_container
	    var scroll_step = scroll_container.rect_size.y - SCROLL_STEP_OFFSET;

	    if event is InputEventKey and event.pressed:
		    if event.physical_scancode == KEY_Z:
			    scroll_container.scroll_vertical -= scroll_step
		    elif event.physical_scancode == KEY_X:
			    scroll_container.scroll_vertical += scroll_step
