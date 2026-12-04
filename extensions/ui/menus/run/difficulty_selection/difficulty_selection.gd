extends "res://ui/menus/run/difficulty_selection/difficulty_selection.gd";

func _ready() -> void :
    ._ready();

    if not RunData.is_coop_run:
        _character_panel._item_description.add_scroll_buttons_hint();
        _weapon_panel._item_description.add_scroll_buttons_hint();


func _input(event: InputEvent) -> void:
    ._input(event)

    if not RunData.is_coop_run:
        _character_panel.handle_input(event);
        _weapon_panel._item_description.handle_input(event);