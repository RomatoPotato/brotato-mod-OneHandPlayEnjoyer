extends "res://ui/menus/pages/menu_profile.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";

onready var lb_texture = $"%lb_texture";
onready var rb_texture = $"%rb_texture";

var tab_left_texture = load("res://mods-unpacked/%s/ui/icons/tab_left_alt.png" % MOD_DIR_NAME);
var tab_right_texture = load("res://mods-unpacked/%s/ui/icons/tab_right_alt.png" % MOD_DIR_NAME);

func _ready():
    _try_change_keyboard_tab_texture();

    UIService.connect("change_device", self, "_device_changed");


func _input(event):
    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Q and view_id > 0:
            active_profile_button(view_id - 1);
        
        if event.physical_scancode == KEY_E and view_id < 2:
            active_profile_button(view_id + 1);


func _try_change_keyboard_tab_texture():
    if UIService.current_device == CoopService.PlayerType.KEYBOARD_AND_MOUSE:
        if tab_left_texture and (lb_texture.texture != tab_left_texture or lb_texture.texture == null):
            lb_texture.texture = tab_left_texture;
        
        if tab_right_texture and (rb_texture.texture != tab_right_texture or rb_texture.texture == null):
            rb_texture.texture = tab_right_texture;


func _device_changed():
    call_deferred("_try_change_keyboard_tab_texture");