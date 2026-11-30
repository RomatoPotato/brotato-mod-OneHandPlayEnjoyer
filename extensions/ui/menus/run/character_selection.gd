extends "res://ui/menus/run/character_selection.gd";

func _input(event: InputEvent) -> void : # TODO: сбрасывать скролл при перелистывании персонажей
    ._input(event);

    var panel_index = _get_keyboard_player_index();
    if panel_index == null:
        return;

    _get_panels()[panel_index].handle_input(event);


func _get_keyboard_player_index():
    if not RunData.is_coop_run:
        return 0

    for player_index in RunData.get_player_count():
        if CoopService.get_player_input_type(player_index) == CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            return player_index