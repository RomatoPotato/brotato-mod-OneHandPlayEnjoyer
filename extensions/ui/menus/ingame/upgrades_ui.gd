extends "res://ui/menus/ingame/upgrades_ui.gd";

func _ready() -> void :
    if _item_popup != null:
        var popup_description = _item_popup._panel._item_description;
        popup_description.add_scroll_buttons_hint();

    if _stats_container != null and not RunData.is_coop_run:
        _stats_container.add_tabs_hint();

        if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            _stats_container.hide_tab_hint();
        else:
            _stats_container.show_tab_hint();


func _input(event: InputEvent) -> void :
    if not is_visible_in_tree():
        return;

    if _stats_container != null:
        _stats_container.handle_input(event);

    var player_count = RunData.get_player_count();
    for player_index in player_count:
        _get_player_container(player_index).handle_input(event);