extends "res://singletons/ui_service.gd";

func _ready():
    pause_mode = Node.PAUSE_MODE_PROCESS; # need this for "change_device" signal working while game is in pause (in ingame_main_menu.tscn)
    ._ready();