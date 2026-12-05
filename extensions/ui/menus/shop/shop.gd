extends "res://ui/menus/shop/shop.gd";

func _ready() -> void :
    _stats_container.add_tabs_hint();
    _init_items_scroll_hint();


func _input(event: InputEvent) -> void :
    _stats_container.handle_input(event, not RunData.is_coop_run);


func _init_items_scroll_hint():
    for item in _get_shop_items_container(0)._shop_items:
        item._item_description.add_scroll_buttons_hint();
