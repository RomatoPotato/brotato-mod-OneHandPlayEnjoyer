extends "res://ui/menus/global/carousel.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const TAB_HINT_NODE_NAME = "TabHint";

var prev_index = 0;


func _set_index(value):
    ._set_index(value);

    var parent_container = get_node_or_null("MarginContainer/HBoxContainer");
    if parent_container == null:
        return;

    var tab_left_hint = parent_container.get_node_or_null(_get_tab_hint_name());
    if tab_left_hint == null:
        return;

    tab_left_hint.modulate.a = 0.0 if value == 0 else 1.0;

    var tab_right_hint = parent_container.get_node_or_null(_get_tab_hint_name(false));
    if tab_right_hint == null:
        return;

    tab_right_hint.modulate.a = 0.0 if value == _get_max_index() else 1.0;


func _on_ArrowLeft_pressed():
    prev_index = index;
    ._on_ArrowLeft_pressed();


func _on_ArrowRight_pressed():
    prev_index = index;
    ._on_ArrowRight_pressed();


func add_tab_hints(hide_left: bool = true, hide_right: bool = false):
    var parent_container = get_node_or_null("MarginContainer/HBoxContainer");
    if parent_container == null:
        return;

    if parent_container.has_node(_get_tab_hint_name()) and parent_container.has_node(_get_tab_hint_name(false)):
        return;

    var tab_hint_scene = load("res://mods-unpacked/%s/ui/tab_hint.tscn" % MOD_DIR_NAME);
    if tab_hint_scene == null:
        return;

    if not parent_container.has_node(_get_tab_hint_name()):
        var tab_left_hint = tab_hint_scene.instance();

        tab_left_hint.name = _get_tab_hint_name();
        tab_left_hint.modulate.a = 0.0 if hide_left else 1.0;

        parent_container.remove_child(arrow_left);
        parent_container.add_child(tab_left_hint);
        parent_container.move_child(tab_left_hint, 0);
        tab_left_hint.add_child(arrow_left);
        tab_left_hint.move_child(arrow_left, 0);
    
    if not parent_container.has_node(_get_tab_hint_name(false)):
        var tab_right_hint = tab_hint_scene.instance();

        tab_right_hint.name = _get_tab_hint_name(false);
        tab_right_hint.is_left = false;
        tab_right_hint.modulate.a = 0.0 if hide_right else 1.0;

        parent_container.remove_child(arrow_right);
        parent_container.add_child(tab_right_hint);
        parent_container.move_child(tab_right_hint, 2);
        tab_right_hint.add_child(arrow_right);


func hide_tab_hints():
    var parent_container = get_node_or_null("MarginContainer/HBoxContainer");
    if parent_container == null:
        return;

    var tab_left_hint = parent_container.get_node_or_null(_get_tab_hint_name());
    if tab_left_hint:
        tab_left_hint.tab_hint_texture.hide();

    var tab_right_hint = parent_container.get_node_or_null(_get_tab_hint_name(false));
    if tab_right_hint:
        tab_right_hint.tab_hint_texture.hide();
        
        
func show_tab_hints():
    var parent_container = get_node_or_null("MarginContainer/HBoxContainer");
    if parent_container == null:
        return;

    var tab_left_hint = parent_container.get_node_or_null(_get_tab_hint_name());
    if tab_left_hint:
        tab_left_hint.tab_hint_texture.show();

    var tab_right_hint = parent_container.get_node_or_null(_get_tab_hint_name(false));
    if tab_right_hint:
        tab_right_hint.tab_hint_texture.show();


func handle_input(event: InputEvent):
    if not is_visible_in_tree():
        return;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_1 and index > 0:
            _on_ArrowLeft_pressed();
        
        if event.physical_scancode == KEY_2 and index < _get_max_index():
            _on_ArrowRight_pressed();


func _get_tab_hint_name(is_left: bool = true):
    if is_left:
        return "%sLeft" % TAB_HINT_NODE_NAME;
    
    return "%sRight" % TAB_HINT_NODE_NAME
