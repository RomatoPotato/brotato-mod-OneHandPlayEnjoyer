extends "res://ui/menus/run/character_selection.gd";

func _input(event: InputEvent) -> void :
    ._input(event);

    var panel_index = _get_keyboard_player_index();
    if panel_index == null:
        return;

    _get_panels()[panel_index].handle_input(event);


func _on_element_focused(element: InventoryElement, inventory_player_index: int, displayPanelData: bool = true) -> void :
    ._on_element_focused(element, inventory_player_index, displayPanelData);

    var player_index = FocusEmulatorSignal.get_player_index(element);
    if player_index < 0:
        return;

    _get_panels()[inventory_player_index]._scroll_container.scroll_vertical = 0;


func _get_keyboard_player_index():
    if not RunData.is_coop_run:
        return 0

    for player_index in RunData.get_player_count():
        if CoopService.get_player_input_type(player_index) == CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            return player_index