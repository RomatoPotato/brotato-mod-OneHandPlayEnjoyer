extends "res://ui/menus/pages/menu_options.gd";

const TAB_TEXTURE_HELPER = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/tab_texture_helper.gd");

var _tab_texture_helper;

func _ready():
    _tab_texture_helper = TAB_TEXTURE_HELPER.new(lb_texture, rb_texture)