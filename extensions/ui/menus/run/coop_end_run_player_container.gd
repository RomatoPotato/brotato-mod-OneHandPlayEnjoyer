extends "res://ui/menus/run/coop_end_run_player_container.gd";


func _ready():
    ._ready();

    if not carousel.are_trigger_buttons_active():
        carousel.add_tab_hints();


func _input(event: InputEvent) -> void :
    if CoopService.is_player_using_gamepad(player_index):
        return;
    
    carousel.handle_input(event);


func _on_Carousel_index_changed(index: int) -> void :
    ._on_Carousel_index_changed(index);

    if index == 1 and not carousel.are_trigger_buttons_active():
        if carousel.prev_index == 0:
            Utils.focus_player_control(carousel.arrow_right, player_index);
        elif carousel.prev_index == 2:
            Utils.focus_player_control(carousel.arrow_left, player_index);