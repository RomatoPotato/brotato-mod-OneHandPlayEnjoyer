extends "res://ui/menus/shop/coop_shop_player_container.gd";

func _ready():
    ._ready();

    if not carousel.are_trigger_buttons_active():
        carousel.add_tab_hints();


func _input(event: InputEvent) -> void :
    if CoopService.is_player_using_gamepad(player_index):
        return;
    
    carousel.handle_input(event);


func _set_focus_after_carousel_index_change(index: int) -> void:
    ._set_focus_after_carousel_index_change(index);

    if index == 1 and not carousel.are_trigger_buttons_active():
        if carousel.prev_index == 0:
            Utils.focus_player_control(carousel.arrow_right, player_index);
        elif carousel.prev_index == 2:
            Utils.focus_player_control(carousel.arrow_left, player_index);
