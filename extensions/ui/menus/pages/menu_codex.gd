extends "res://ui/menus/pages/menu_codex.gd";

const TAB_TEXTURE_HELPER = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/tab_texture_helper.gd");

const tier_1_hint_icon = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/icons/OHPE_key_1.png");
const tier_2_hint_icon = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/icons/OHPE_key_2.png");
const tier_3_hint_icon = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/icons/OHPE_key_3.png");
const tier_4_hint_icon = preload("res://mods-unpacked/RomatoPotato-OneHandPlayEnjoyer/ui/icons/OHPE_key_4.png");

const tier_hint_icons_by_tier = [tier_1_hint_icon, tier_2_hint_icon, tier_3_hint_icon, tier_4_hint_icon];

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";
const SCROLL_BUTTONS_HINT_NODE_NAME = "ScrollButtonsHint";
const TIER_HINT_NODE_NAME = "TierHint";
const SCROLL_STEP_OFFSET = 40; # for user to see previous info and not get confused

onready var root = $root;
onready var better_tab_container = $root / BetterTabContainer;
onready var tab_container = $root / BetterTabContainer / TabContainer;

var _tab_texture_helper;
var _current_scroll_container = null;

func _ready():
    _tab_texture_helper = TAB_TEXTURE_HELPER.new(lb_texture, rb_texture);

    var all_item_containers = [null, scroll_right_item, scroll_right_weapons, scroll_right_enemies];
    var tier_buttons = [but_tier0, but_tier1, but_tier2, but_tier3];

    _add_scroll_buttons_hint();
    _add_button_tiers_hint(tier_buttons);

    _try_show_scroll_hint();
    _try_show_button_tier_hint(tier_buttons);

    tab_container.connect("tab_changed", self, "_check_tab", [all_item_containers]);
    scroll_right_item.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar", [scroll_right_item]);
    scroll_right_weapons.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar", [scroll_right_weapons]);
    scroll_right_enemies.get_v_scrollbar().connect("visibility_changed", self, "_check_scrollbar", [scroll_right_enemies]);

    UIService.connect("change_device", self, "_try_show_scroll_hint");
    UIService.connect("change_device", self, "_try_show_button_tier_hint", [tier_buttons]);


func _input(event: InputEvent):
    if not self.visible or _current_scroll_container == null:
        return;

    var scroll_step = _current_scroll_container.rect_size.y - SCROLL_STEP_OFFSET;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Z:
            _current_scroll_container.scroll_vertical -= scroll_step
        elif event.physical_scancode == KEY_X:
            _current_scroll_container.scroll_vertical += scroll_step


    if _current_scroll_container == scroll_right_weapons:        
        if event is InputEventKey and event.pressed and not event.is_echo():
            if event.physical_scancode == KEY_1 and not but_tier0.disabled:
                but_tier0.emit_signal("pressed");
            if event.physical_scancode == KEY_2 and not but_tier1.disabled:
                but_tier1.emit_signal("pressed");
            if event.physical_scancode == KEY_3 and not but_tier2.disabled:
                but_tier2.emit_signal("pressed");
            if event.physical_scancode == KEY_4 and not but_tier3.disabled:
                but_tier3.emit_signal("pressed");


func _on_InventoryItems_element_pressed(element: InventoryElement):
    ._on_InventoryItems_element_pressed(element);
    scroll_right_item.scroll_vertical = 0;


func _on_InventoryWeapons_element_pressed(element: InventoryElement):
    ._on_InventoryWeapons_element_pressed(element);

    scroll_right_weapons.scroll_vertical = 0;


func _on_InventoryEnemies_element_pressed(element: InventoryElement):
    ._on_InventoryEnemies_element_pressed(element);
    scroll_right_enemies.scroll_vertical = 0;


func _add_scroll_buttons_hint() -> void:
    if has_node(SCROLL_BUTTONS_HINT_NODE_NAME):
	    return;
	
    var scroll_buttons_hint_scene = load("res://mods-unpacked/%s/ui/scroll_buttons_hint.tscn" % MOD_DIR_NAME);
    if scroll_buttons_hint_scene == null:
        return;

    var scroll_buttons_hint = scroll_buttons_hint_scene.instance() as ScrollButtonsHint;

    var scrollbar_width = $"%scroll_right_items".get_v_scrollbar().rect_size.x;
    var tab_container_right_pos = better_tab_container.rect_position.x + better_tab_container.rect_size.x;
    var tab_container_bottom_pos = better_tab_container.rect_position.y + better_tab_container.rect_size.y;
    var hint_height = 60;
    var offset = 16;
    var hint_ratio = scroll_buttons_hint.get_ratio();

    scroll_buttons_hint.hint_height = hint_height;
    scroll_buttons_hint.hint_width = scroll_buttons_hint.hint_height * hint_ratio;
    scroll_buttons_hint.padding_right = -tab_container_right_pos + scrollbar_width + offset;
    scroll_buttons_hint.padding_bottom = -tab_container_bottom_pos - hint_height - offset;
    scroll_buttons_hint.transparency = 1;
    scroll_buttons_hint.hide();

    root.add_child(scroll_buttons_hint);


func _show_scroll_buttons_hint() -> void:
    var scroll_buttons_hint = root.get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

    if _current_scroll_container and not _current_scroll_container.get_v_scrollbar().visible:
	    return;

    if scroll_buttons_hint:
        scroll_buttons_hint.show();
	
	
func _hide_scroll_buttons_hint() -> void:
    var scroll_buttons_hint = root.get_node_or_null(SCROLL_BUTTONS_HINT_NODE_NAME);

    if scroll_buttons_hint:
        scroll_buttons_hint.hide();


func _add_button_tiers_hint(tier_buttons: Array):
    var tier_hint_scene = load("res://mods-unpacked/%s/ui/tier_hint.tscn" % MOD_DIR_NAME);
    if tier_hint_scene == null:
        return;

    for i in range(tier_buttons.size()):
        var button = tier_buttons[i];

        if button.has_node(TIER_HINT_NODE_NAME):
            continue;

        var tier_hint = tier_hint_scene.instance();
        tier_hint.tier = i;
        tier_hint.hide();

        button.add_child(tier_hint);


func _show_button_tiers_hint(tier_buttons: Array):
    for i in range(tier_buttons.size()):
        var button = tier_buttons[i];

        if button.disabled:
            continue;

        var tier_hint = button.get_node_or_null(TIER_HINT_NODE_NAME);
    
        if tier_hint:
            tier_hint.show();


func _hide_button_tiers_hint(tier_buttons: Array):
    for i in range(tier_buttons.size()):
        var button = tier_buttons[i];

        var tier_hint = button.get_node_or_null(TIER_HINT_NODE_NAME);

        if tier_hint:
            tier_hint.hide();


func _check_tab(_tab: int, scroll_containers: Array):
    _current_scroll_container = scroll_containers[_tab];

    var one_has_scrollbar = false;

    for i in range(scroll_containers.size()):
        var scroll_container = scroll_containers[i];
        if scroll_container == null:
            continue;

        if i == _tab and scroll_container.get_v_scrollbar().visible:
            one_has_scrollbar = true;
            break;

    if one_has_scrollbar:
        _try_show_scroll_hint();
    else:
        _hide_scroll_buttons_hint();


func _check_scrollbar(checked_container: ScrollContainer):
    if checked_container.get_v_scrollbar().visible:
        _try_show_scroll_hint();
    else:
        _hide_scroll_buttons_hint();


func _try_show_scroll_hint():
    if _current_scroll_container == null:
        return;
	
    if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
        _hide_scroll_buttons_hint();
    else:
	    _show_scroll_buttons_hint();


func _try_show_button_tier_hint(tier_buttons: Array):
    if UIService.current_device != CoopService.PlayerType.KEYBOARD_AND_MOUSE:
        _hide_button_tiers_hint(tier_buttons);
    else:
	    _show_button_tiers_hint(tier_buttons);
