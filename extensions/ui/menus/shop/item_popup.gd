extends "res://ui/menus/shop/item_popup.gd";

func _input(event: InputEvent) -> void :
    ._input(event);

    if visible:
        _panel._item_description.handle_input(event);


func _notification(what):
    ._notification(what);

    if what == NOTIFICATION_VISIBILITY_CHANGED:
	    if RunData.is_coop_run:
		    set_process_input(is_visible_in_tree())


func display_element(element: InventoryElement) -> void :
    .display_element(element);

    if visible:
        _panel._item_description._scroll_container.scroll_vertical = 0;