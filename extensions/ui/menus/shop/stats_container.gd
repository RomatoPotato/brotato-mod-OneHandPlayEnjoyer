extends "res://ui/menus/shop/stats_container.gd";

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const TABS_HINT_NODE_NAME = "StatsTabsHint";

var is_alt = false;

func _ready() -> void :
    _try_show_tab_hint();

    UIService.connect("change_device", self, "_try_show_tab_hint");


func add_tabs_hint(alt: bool = false) -> void:
    var parent_container = get_node_or_null("MarginContainer/VBoxContainer2");
    if parent_container == null:
        return;

    if parent_container.has_node(TABS_HINT_NODE_NAME):
        return;

    var tabs_hint_scene = load("res://mods-unpacked/%s/ui/stats_tabs_hint.tscn" % MOD_DIR_NAME);
    if tabs_hint_scene == null:
        return;

    parent_container.remove_child(title_label);

    var tabs_hint = tabs_hint_scene.instance();
    tabs_hint.is_alt = alt;
    tabs_hint.add_child(title_label);
    tabs_hint.move_child(title_label, 1);

    parent_container.add_child(tabs_hint);
    parent_container.move_child(tabs_hint, 0);

    is_alt = alt;


func show_tab_hint():
    var parent_container = get_node_or_null("MarginContainer/VBoxContainer2");
    if parent_container == null:
        return;

    var tabs_hint = parent_container.get_node_or_null(TABS_HINT_NODE_NAME);
    if tabs_hint:
        tabs_hint.tab_left_hint.show();
        tabs_hint.tab_right_hint.show();


func hide_tab_hint():
    var parent_container = get_node_or_null("MarginContainer/VBoxContainer2");
    if parent_container == null:
        return;

    var tabs_hint = parent_container.get_node_or_null(TABS_HINT_NODE_NAME);
    if tabs_hint:
        tabs_hint.tab_left_hint.hide();
        tabs_hint.tab_right_hint.hide();


func _try_show_tab_hint():
    if not RunData.is_coop_run: 
        if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
            hide_tab_hint();
        else:
            show_tab_hint();

    
func handle_input(event: InputEvent, handle_flag: bool = true):
    if not is_visible_in_tree():
        return;

    if event is InputEventKey and event.pressed and handle_flag:
        if (is_alt and (event.physical_scancode == KEY_Q or event.physical_scancode == KEY_E)) or (not is_alt and (event.physical_scancode == KEY_1 or event.physical_scancode == KEY_2)):
            if focused_tab == Tab.PRIMARY:
                update_tab(Tab.SECONDARY);
            else:
                update_tab(Tab.PRIMARY);