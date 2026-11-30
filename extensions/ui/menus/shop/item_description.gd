extends "res://ui/menus/shop/item_description.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const SCROLL_BUTTONS_HINT_NODE_NAME = "ScrollButtonsHint"
const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused
const COOP_SCROLL_UP_ACTION = "coop_scroll_up";
const COOP_SCROLL_DOWN_ACTION = "coop_scroll_down";

func _ready() -> void : # TODO: убрать кнопки у кооп персонажей, играющих не с клавы
    ._ready();

    _ensure_coop_keyboard_actions();
    _replace_separation();
    _add_scroll_buttons_hint();
		
    var v_bar = _scroll_container.get_v_scrollbar();

    if v_bar:
        v_bar.connect("visibility_changed", self, "_check_scrollbar")


func _ensure_coop_keyboard_actions() -> void: # without adding inputs they'll not work in coop
    var remapped_device = CoopService.KEYBOARD_REMAPPED_DEVICE_ID;

    var scroll_up_event = InputEventKey.new();
    scroll_up_event.physical_scancode = KEY_Z;
    InputService.add_action(COOP_SCROLL_UP_ACTION, remapped_device, 0, scroll_up_event);

    var scroll_down_event = InputEventKey.new();
    scroll_down_event.physical_scancode = KEY_X;
    InputService.add_action(COOP_SCROLL_DOWN_ACTION, remapped_device, 0, scroll_down_event);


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


func _add_scroll_buttons_hint() -> void:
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


func _show_scroll_buttons_hint() -> void:
    var scroll_buttons_hint = get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

    if scroll_buttons_hint:
        scroll_buttons_hint.show();
    
    
func _hide_scroll_buttons_hint() -> void:
    var scroll_buttons_hint = get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

    if scroll_buttons_hint:
        scroll_buttons_hint.hide();


func _check_scrollbar() -> void:
	var v_bar = _scroll_container.get_v_scrollbar();

	if v_bar.visible:
		_show_scroll_buttons_hint();
	else:
		_hide_scroll_buttons_hint();


func handle_input(event: InputEvent):
    var scroll_step = _scroll_container.rect_size.y - SCROLL_STEP_OFFSET;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Z:
            _scroll_container.scroll_vertical -= scroll_step
        elif event.physical_scancode == KEY_X:
            _scroll_container.scroll_vertical += scroll_step