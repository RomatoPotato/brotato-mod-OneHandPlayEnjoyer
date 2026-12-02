extends "res://ui/menus/run/end_run.gd";

func _ready() -> void :
    _stats_container.add_tabs_hint();


func _input(event: InputEvent) -> void :
    _stats_container.handle_input(event, not RunData.is_coop_run)