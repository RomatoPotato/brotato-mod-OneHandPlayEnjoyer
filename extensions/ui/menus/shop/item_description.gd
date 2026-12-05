extends "res://ui/menus/shop/item_description.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const SCROLL_BUTTONS_HINT_NODE_NAME = "ScrollButtonsHint"
const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused

var disable_scrollbar_check = false;
var show_hint = true;

func _ready() -> void : # TODO: убрать кнопки у кооп персонажей, играющих не с клавы
	_replace_separation();
	_try_show_hint();

	_scroll_container.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar");

	UIService.connect("change_device", self, "_try_show_hint");


func _replace_separation() -> void: # necessary to maintain the same height of this element
	var separation = 0;

	if has_constant_override("separation"):
		separation = get_constant("separation");

		add_constant_override("separation", 0); # 1. remove separation from parent's VBoxContainer

		var h_box = get_node_or_null("HBoxContainer") as HBoxContainer;
		if h_box: # 2. add same separation faking with node after HBoxContainer
			var separator = Control.new();
			separator.rect_min_size.y = separation;

			add_child(separator);
			move_child(separator, h_box.get_index() + 1);

		var separator = Control.new(); # 3. after scroll container node
		separator.rect_min_size.y = separation;

		add_child(separator);
		move_child(separator, _scroll_container.get_index() + 1);


func add_scroll_buttons_hint() -> void:
	if has_node(SCROLL_BUTTONS_HINT_NODE_NAME):
		return;
	
	var scroll_buttons_hint_scene = load("res://mods-unpacked/%s/ui/scroll_buttons_hint.tscn" % MOD_DIR_NAME);

	if scroll_buttons_hint_scene == null:
		return

	var scroll_buttons_hint = scroll_buttons_hint_scene.instance() as ScrollButtonsHint;
	var scrollbar_width = _scroll_container.get_v_scrollbar().rect_size.x;

	scroll_buttons_hint.move_left(scrollbar_width);
	scroll_buttons_hint.hide();

	add_child(scroll_buttons_hint);
	move_child(scroll_buttons_hint, _scroll_container.get_index() + 1);


func show_scroll_buttons_hint() -> void:
	if not show_hint:
	    hide_scroll_buttons_hint();
	    return;

	var scroll_buttons_hint = get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

	if not _scroll_container.get_v_scrollbar().visible:
	    return;

	if scroll_buttons_hint:
	    scroll_buttons_hint.show();
	
	
func hide_scroll_buttons_hint() -> void:
	var scroll_buttons_hint = get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

	if scroll_buttons_hint:
		scroll_buttons_hint.hide();


func _try_show_hint():
	if RunData.is_coop_run:
		if CoopService.is_player_using_keyboard(_player_index):
			show_hint = true;
		else:
			show_hint = false;
		return;
	
	if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
		show_hint = false;
		hide_scroll_buttons_hint();
	else:
		show_hint = true;
		show_scroll_buttons_hint();


func _check_scrollbar() -> void: # TODO: попробовать поменять на set_item()
	if disable_scrollbar_check:
		return;

	var v_bar = _scroll_container.get_v_scrollbar();

	if v_bar.visible:
		show_scroll_buttons_hint();
	else:
		hide_scroll_buttons_hint();


func handle_input(event: InputEvent):
	var scroll_step = _scroll_container.rect_size.y - SCROLL_STEP_OFFSET;

	if event is InputEventKey and event.pressed:
		if event.physical_scancode == KEY_Z:
			_scroll_container.scroll_vertical -= scroll_step
		elif event.physical_scancode == KEY_X:
			_scroll_container.scroll_vertical += scroll_step
