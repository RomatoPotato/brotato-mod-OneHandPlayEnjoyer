extends "res://ui/menus/ingame/coop_upgrades_ui_player_container.gd";

func _ready():
    if not carousel.are_trigger_buttons_active():
        carousel.add_tab_hints();


func _input(event: InputEvent) -> void :
    if CoopService.is_player_using_keyboard(player_index):
        carousel.handle_input(event);


func _on_Carousel_index_changed(index: int) -> void :
    ._on_Carousel_index_changed(index);

    if carousel.are_trigger_buttons_active():
        return;

    if index == 1:
        if carousel.prev_index == 0:
            Utils.focus_player_control(carousel.arrow_right, player_index, focus_emulator);
        elif carousel.prev_index == 2:
            Utils.focus_player_control(carousel.arrow_left, player_index, focus_emulator);

    if index == 2:
        if carousel.prev_index == 1:
            Utils.focus_player_control(carousel.arrow_right, player_index, focus_emulator);
        elif carousel.prev_index == 3:
            Utils.focus_player_control(carousel.arrow_left, player_index, focus_emulator);
