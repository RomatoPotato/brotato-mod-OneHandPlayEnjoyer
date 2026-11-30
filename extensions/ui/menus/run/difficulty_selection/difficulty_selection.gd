extends "res://ui/menus/run/difficulty_selection/difficulty_selection.gd";

func _input(event: InputEvent) -> void:
    ._input(event)

    if not RunData.is_coop_run:
        _character_panel.handle_input(event);
        _weapon_panel._item_description.handle_input(event);