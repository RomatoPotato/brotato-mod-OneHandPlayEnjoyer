extends "res://ui/menus/shop/shop.gd";

func _ready() -> void :
    _stats_container.add_tabs_hint();

    _try_show_tab_hint();
    _init_items_scroll_hint();

    UIService.connect("change_device", self, "_try_show_tab_hint");


func _input(event: InputEvent) -> void :
    _stats_container.handle_input(event, not RunData.is_coop_run);


func _try_show_tab_hint():
    if not RunData.is_coop_run: 
        if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            _stats_container.hide_tab_hint();
        else:
            _stats_container.show_tab_hint();


func _init_items_scroll_hint():
    for item in _get_shop_items_container(0)._shop_items:
        item._item_description.add_scroll_buttons_hint();
