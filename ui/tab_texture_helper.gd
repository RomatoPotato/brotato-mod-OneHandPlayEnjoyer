extends Reference

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";

var _lb_texture: InputIcon;
var _rb_texture: InputIcon;
var _tab_left_texture: Resource;
var _tab_right_texture: Resource;

func _init(lb_texture: InputIcon, rb_texture: InputIcon):
    _lb_texture = lb_texture;
    _rb_texture = rb_texture;

    _tab_left_texture = load("res://mods-unpacked/%s/ui/icons/OHPE_tab_left_alt.png" % MOD_DIR_NAME);
    _tab_right_texture = load("res://mods-unpacked/%s/ui/icons/OHPE_tab_right_alt.png" % MOD_DIR_NAME);

    _try_change_keyboard_tab_texture();

    UIService.connect("change_device", self, "_device_changed");


func _try_change_keyboard_tab_texture():
    if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
        return;

    if _tab_left_texture and (_lb_texture.texture != _tab_left_texture or _lb_texture.texture == null):
        _lb_texture.texture = _tab_left_texture;

    if _tab_right_texture and (_rb_texture.texture != _tab_right_texture or _rb_texture.texture == null):
        _rb_texture.texture = _tab_right_texture;


func _device_changed():
    call_deferred("_try_change_keyboard_tab_texture");
