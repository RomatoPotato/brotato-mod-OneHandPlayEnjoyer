extends "res://ui/menus/global/focus_emulator.gd";

const COOP_SCROLL_UP_ACTION = "coop_scroll_up";
const COOP_SCROLL_DOWN_ACTION = "coop_scroll_down";
const COOP_TAB_LEFT_ACTION = "tab_left";
const COOP_TAB_LEFT_ALT_ACTION = "tab_left_alt";
const COOP_TAB_RIGHT_ACTION = "tab_right";

func _ui_action_names() -> Array:
    var actions = ._ui_action_names();

    actions.append(COOP_SCROLL_UP_ACTION);
    actions.append(COOP_SCROLL_DOWN_ACTION);
    actions.append(COOP_TAB_LEFT_ACTION);
    actions.append(COOP_TAB_LEFT_ALT_ACTION);
    actions.append(COOP_TAB_RIGHT_ACTION);
    
    return actions;
