extends "res://singletons/input_service.gd";

const COOP_SCROLL_UP_ACTION = "coop_scroll_up";
const COOP_SCROLL_DOWN_ACTION = "coop_scroll_down";
const COOP_TAB_LEFT_ACTION = "tab_left";
const COOP_TAB_LEFT_ALT_ACTION = "tab_left_alt";
const COOP_TAB_RIGHT_ACTION = "tab_right";

func _copy_device_actions():
	._copy_device_actions()
	_add_coop_keyboard_actions()


func _add_coop_keyboard_actions() -> void:
	var remapped_device = CoopService.KEYBOARD_REMAPPED_DEVICE_ID

	var scroll_up_event = InputEventKey.new()
	scroll_up_event.physical_scancode = KEY_Z
	add_action(COOP_SCROLL_UP_ACTION, remapped_device, 0, scroll_up_event)

	var scroll_down_event = InputEventKey.new()
	scroll_down_event.physical_scancode = KEY_X
	add_action(COOP_SCROLL_DOWN_ACTION, remapped_device, 0, scroll_down_event)

	var tab_left_event = InputEventKey.new()
	tab_left_event.physical_scancode = KEY_1
	add_action(COOP_TAB_LEFT_ACTION, remapped_device, 0, tab_left_event)

	var tab_left_alt_event = InputEventKey.new()
	tab_left_alt_event.physical_scancode = KEY_Q
	add_action(COOP_TAB_LEFT_ALT_ACTION, remapped_device, 0, tab_left_alt_event)

	var tab_right_event = InputEventKey.new()
	tab_right_event.physical_scancode = KEY_2
	add_action(COOP_TAB_RIGHT_ACTION, remapped_device, 0, tab_right_event)
