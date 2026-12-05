extends "res://ui/menus/run/weapon_selection.gd";

func _ready() -> void :
    ._ready();

    if RunData.is_coop_run:
        for player_index in RunData.get_player_count():
            if CoopService.is_player_using_keyboard(player_index):
                _get_panels()[player_index]._item_description.add_scroll_buttons_hint();
                _get_panels()[player_index]._item_description.show_hint = true;
    else:
        _get_panels()[0]._item_description.add_scroll_buttons_hint();


func _input(event: InputEvent) -> void:
    ._input(event)

    if RunData.is_coop_run:
        for player_index in RunData.get_player_count():
            var panel = _get_panels()[player_index];

            if CoopService.is_player_using_keyboard(player_index):
                panel._item_description.handle_input(event)

            if not RunData.player_has_weapon_slots(player_index):
                continue;

            if Utils.is_player_action_pressed(event, player_index, CoopShowCharacterHint.UI_ACTION) or Utils.is_player_action_released(event, player_index, CoopShowCharacterHint.UI_ACTION):
                panel._item_description._scroll_container.scroll_vertical = 0;
    else:
        _character_panel.handle_input(event);
        _get_panels()[0]._item_description.handle_input(event);