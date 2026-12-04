extends "res://ui/menus/shop/coop_item_popup.gd";

const COOP_SCROLL_UP_ACTION = "coop_scroll_up";
const COOP_SCROLL_DOWN_ACTION = "coop_scroll_down";

func _set_player_index(value: int) -> void :
    ._set_player_index(value);

    if CoopService.is_player_using_keyboard(player_index):
        _panel._item_description.add_scroll_buttons_hint();


func _input(event: InputEvent) -> void :
    if not _active:
        return;

    if Utils.is_player_action_pressed(event, player_index, COOP_SCROLL_DOWN_ACTION) or Utils.is_player_action_pressed(event, player_index, COOP_SCROLL_UP_ACTION):
        _panel._item_description.handle_input(event);
