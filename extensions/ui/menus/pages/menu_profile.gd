extends "res://ui/menus/pages/menu_profile.gd";

const TAB_TEXTURE_HELPER = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/tab_texture_helper.gd");

onready var lb_texture: InputIcon = $"%lb_texture";
onready var rb_texture: InputIcon = $"%rb_texture";

var _tab_texture_helper;

func _ready():
    _tab_texture_helper = TAB_TEXTURE_HELPER.new(lb_texture, rb_texture);


func _input(event):
    if not self.visible:
	    return;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Q and view_id > 0:
            active_profile_button(view_id - 1);
        
        if event.physical_scancode == KEY_E and view_id < 2:
            active_profile_button(view_id + 1);