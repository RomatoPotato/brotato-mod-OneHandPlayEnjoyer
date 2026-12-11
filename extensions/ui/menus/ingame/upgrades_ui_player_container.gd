extends "res://ui/menus/ingame/upgrades_ui_player_container.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const SCROLL_BUTTONS_HINT_NODE_NAME = "ScrollButtonsHint"
const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused

var show_hint = true;

func _ready() -> void :
	_add_scroll_buttons_hint();
	_try_show_hint();

	if _item_description_scroll != null:
		_item_description_scroll.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar");

	UIService.connect("change_device", self, "_try_show_hint");


func _add_scroll_buttons_hint() -> void:
	if _item_panel_container.has_node(SCROLL_BUTTONS_HINT_NODE_NAME):
		return;
	
	var scroll_buttons_hint_scene = load("res://mods-unpacked/%s/ui/scroll_buttons_hint.tscn" % MOD_DIR_NAME);
	if scroll_buttons_hint_scene == null:
		return

	var scroll_buttons_hint = scroll_buttons_hint_scene.instance();
	scroll_buttons_hint.padding_bottom = 8;
	scroll_buttons_hint.hide();

	_item_panel_container.add_child(scroll_buttons_hint);


func _show_scroll_buttons_hint() -> void:
	if not show_hint:
	    _hide_scroll_buttons_hint();
	    return;

	if _item_description_scroll == null or not _item_description_scroll.get_v_scrollbar().visible:
	    return;
		
	var scroll_buttons_hint = _item_panel_container.get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

	if scroll_buttons_hint:
	    scroll_buttons_hint.show();
	
	
func _hide_scroll_buttons_hint() -> void:
	if _item_description_scroll == null:
	    return;
	
	var scroll_buttons_hint = _item_panel_container.get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

	if scroll_buttons_hint:
		scroll_buttons_hint.hide();


func _try_show_hint():
	if RunData.is_coop_run:
		if CoopService.is_player_using_keyboard(player_index):
			show_hint = true;
		else:
			show_hint = false;
		return;
	
	if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
		show_hint = false;
		_hide_scroll_buttons_hint();
	else:
		show_hint = true;
		_show_scroll_buttons_hint();


func _check_scrollbar() -> void:
	if _item_description_scroll == null:
		return;

	var v_bar = _item_description_scroll.get_v_scrollbar();

	if v_bar.visible:
		_show_scroll_buttons_hint();
	else:
		_hide_scroll_buttons_hint();


func handle_input(event: InputEvent):
    if not is_visible_in_tree() or _item_description_scroll == null:
        return;

    var scroll_step = _item_description_scroll.rect_size.y - SCROLL_STEP_OFFSET;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Z:
	        _item_description_scroll.scroll_vertical -= scroll_step
        elif event.physical_scancode == KEY_X:
	        _item_description_scroll.scroll_vertical += scroll_step
