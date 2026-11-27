extends "res://ui/menus/shop/base_shop.gd"

func _input(event: InputEvent) -> void:
    for player_index in RunData.get_player_count():
	    var shop_item = _focused_shop_item[player_index];
		
	    if shop_item == null:
	        return;
		
	    shop_item._item_description.handle_input(event);
