extends "res://ui/menus/ingame/character_panel_ui.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const SCROLL_BUTTONS_HINT_ALT_NODE_NAME = "ScrollButtonsHint";
const BOTTOM_OFFSET_FALLBACK = 8;
const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused

var show_hint = true;

func _ready() -> void :
    _add_scroll_buttons_hint();
    _try_show_hint();

    if not RunData.is_coop_run:
        _scroll_container.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar");

    UIService.connect("change_device", self, "_try_show_hint");


func set_data(p_item_data: ItemParentData, _player_index: int) -> void :
    .set_data(p_item_data, _player_index);

    if CoopService.is_player_using_keyboard(player_index):
        var v_bar = _scroll_container.get_v_scrollbar();

        if _global_container.visible and v_bar.visible:
            _show_scroll_buttons_hint();
        else:
            _hide_scroll_buttons_hint();


func _add_scroll_buttons_hint() -> void:
    if has_node(SCROLL_BUTTONS_HINT_ALT_NODE_NAME):
        return;
	
    var scroll_buttons_hint_scene = load("res://mods-unpacked/%s/ui/scroll_buttons_hint.tscn" % MOD_DIR_NAME);

    if scroll_buttons_hint_scene == null:
        return

    var character_infos_parent = _character_infos_container.get_parent() as VBoxContainer;
    var scroll_buttons_hint = scroll_buttons_hint_scene.instance();
    var scrollbar_width = _scroll_container.get_v_scrollbar().rect_size.x;

    scroll_buttons_hint.is_alt = true;
    scroll_buttons_hint.padding_right = scrollbar_width;
    scroll_buttons_hint.padding_bottom = _get_bottom_offset();
    scroll_buttons_hint.hide();

    character_infos_parent.add_child(scroll_buttons_hint);
    character_infos_parent.move_child(scroll_buttons_hint, _rightPanel.get_index() + 1);

    _replace_separation(character_infos_parent);


func _replace_separation(character_infos_parent: VBoxContainer) -> void: # necessary for element to not twitch
    var separation = 0;

    if character_infos_parent.has_constant_override("separation"):
        separation = character_infos_parent.get_constant("separation");

        character_infos_parent.add_constant_override("separation", 0);

        var separator = Control.new();
        separator.rect_min_size.y = separation;

        character_infos_parent.add_child(separator);
        character_infos_parent.move_child(separator, 1);


func _get_bottom_offset():
    var margin_container = _scroll_container.get_node_or_null("MarginContainer") as MarginContainer;
    if margin_container == null:
        return BOTTOM_OFFSET_FALLBACK;

    var v_box_container = margin_container.get_node_or_null("VBoxContainer") as VBoxContainer;
    if v_box_container == null:
        return BOTTOM_OFFSET_FALLBACK;

    var offset = margin_container.margin_bottom - v_box_container.margin_bottom;

    if offset > 0:
        return offset;

    return BOTTOM_OFFSET_FALLBACK;


func _show_scroll_buttons_hint() -> void:
    if not show_hint or _random_icon_container.visible:
        _hide_scroll_buttons_hint();
        return;

    if not _scroll_container.get_v_scrollbar().visible:
        return;

    var character_infos_parent = _character_infos_container.get_parent();
    var scroll_buttons_hint = character_infos_parent.get_node_or_null(SCROLL_BUTTONS_HINT_ALT_NODE_NAME);

    if scroll_buttons_hint:
        scroll_buttons_hint.show();
    
    
func _hide_scroll_buttons_hint() -> void:
    var character_infos_parent = _character_infos_container.get_parent();
    var scroll_buttons_hint = character_infos_parent.get_node_or_null(SCROLL_BUTTONS_HINT_ALT_NODE_NAME);

    if scroll_buttons_hint:
        scroll_buttons_hint.hide();


func _check_scrollbar() -> void:
    var v_bar = _scroll_container.get_v_scrollbar();

    if _global_container.visible and v_bar.visible:
	    _show_scroll_buttons_hint();
    else:
	    _hide_scroll_buttons_hint();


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


func handle_input(event: InputEvent):
    var scroll_step = _scroll_container.rect_size.y - SCROLL_STEP_OFFSET;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_C:
            _scroll_container.scroll_vertical -= scroll_step
        elif event.physical_scancode == KEY_V:
            _scroll_container.scroll_vertical += scroll_step