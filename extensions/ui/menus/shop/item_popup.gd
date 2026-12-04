extends "res://ui/menus/shop/item_popup.gd";

var is_in_coop_menu = false;

func _ready() -> void :
    if not RunData.is_coop_run:
        _panel._item_description.add_scroll_buttons_hint();


func _input(event: InputEvent) -> void :
    ._input(event);

    if visible and (not RunData.is_coop_run or RunData.is_coop_run and is_in_coop_menu):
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