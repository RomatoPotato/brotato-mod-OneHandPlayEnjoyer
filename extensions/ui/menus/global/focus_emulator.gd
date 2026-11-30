extends "res://ui/menus/global/focus_emulator.gd";

const COOP_SCROLL_UP_ACTION = "coop_scroll_up";
const COOP_SCROLL_DOWN_ACTION = "coop_scroll_down";

func _ui_action_names() -> Array:
    var actions = ._ui_action_names();

    actions.append(COOP_SCROLL_UP_ACTION);
    actions.append(COOP_SCROLL_DOWN_ACTION);
    
    return actions;
