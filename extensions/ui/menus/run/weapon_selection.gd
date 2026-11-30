extends "res://ui/menus/run/weapon_selection.gd";

func _input(event: InputEvent) -> void: # TODO: сбрасывать скролл при смене персонажа на оружие и обратно на F
    ._input(event)

    if RunData.is_coop_run:
        for player_index in RunData.get_player_count():
            if CoopService.get_player_input_type(player_index) == CoopService.PlayerType.KEYBOARD_AND_MOUSE:
                _get_panels()[player_index]._item_description.handle_input(event)
    else:
        _character_panel.handle_input(event);
        _get_panels()[0]._item_description.handle_input(event);