extends "res://ui/menus/ingame/ingame_main_menu.gd";

func init(p_player_index: = 0) -> void :
    .init(p_player_index);

    _coop_player_selector.add_tab_hints(true if p_player_index == 0 else false, true if p_player_index + 1 == CoopService.connected_players.size() else false);
    _stats_container.add_tabs_hint(true);

    if CoopService.get_remapped_player_device(p_player_index) == CoopService.KEYBOARD_REMAPPED_DEVICE_ID:
        _coop_player_selector.show_tab_hints();
        _stats_container.show_tab_hint();
    else:
        _coop_player_selector.hide_tab_hints();
        _stats_container.hide_tab_hint();


func _input(event: InputEvent) -> void :
    _coop_player_selector.handle_input(event);
    _stats_container.handle_input(event);
