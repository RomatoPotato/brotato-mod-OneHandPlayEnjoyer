extends "res://ui/menus/ingame/ingame_main_menu.gd";

func init(p_player_index: = 0) -> void :
    .init(p_player_index);

    _coop_player_selector.add_tab_hints(true if p_player_index == 0 else false, true if p_player_index + 1 == CoopService.connected_players.size() else false);
    _stats_container.add_tabs_hint(RunData.is_coop_run);

    var popup_description = _item_popup._panel._item_description;
    popup_description.add_scroll_buttons_hint();

    if RunData.is_coop_run:
        if CoopService.get_remapped_player_device(p_player_index) == CoopService.KEYBOARD_REMAPPED_DEVICE_ID:
            _coop_player_selector.show_tab_hints();
            _stats_container.show_tab_hint();
            
            popup_description.show_hint = true;
            popup_description.disable_scrollbar_check = false;
            popup_description.show_scroll_buttons_hint();
            _item_popup.is_in_coop_menu = true;
        else:
            _coop_player_selector.hide_tab_hints();
            _stats_container.hide_tab_hint();

            popup_description.show_hint = false;
            popup_description.disable_scrollbar_check = true;
            popup_description.hide_scroll_buttons_hint();
            _item_popup.is_in_coop_menu = false;
    else:
        if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            _stats_container.hide_tab_hint();
        else:
            _stats_container.show_tab_hint();


func _input(event: InputEvent) -> void :
    _coop_player_selector.handle_input(event);
    _stats_container.handle_input(event);
