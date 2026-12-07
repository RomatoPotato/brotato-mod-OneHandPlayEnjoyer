class_name ScrollButtonsHint
extends Control

export (Texture) var scroll_down_texture;
export (Texture) var scroll_down_alt_texture;
export (Texture) var scroll_up_texture;
export (Texture) var scroll_up_alt_texture;
export (int) var hint_width = 45;
export (int) var hint_height = 33;
export (float) var transparency = 0.58;

onready var scroll_down_hint: TextureRect = $"%ScrollDownHint";
onready var scroll_up_hint: TextureRect = $"%ScrollUpHint";

var padding_right = 0.0;
var padding_bottom = 0.0;

var is_alt = false;

const PADDING = 5;

func _ready():
	_set_hints();
	_set_textures();


func get_ratio():
	return hint_width / hint_height;


func _set_hints():
	scroll_up_hint.rect_position = Vector2(-hint_width * 2 - padding_right - PADDING, -hint_height - padding_bottom - PADDING);
	scroll_up_hint.rect_size = Vector2(hint_width, hint_height);
	scroll_up_hint.modulate.a = transparency;

	scroll_down_hint.rect_position = Vector2(-hint_width - padding_right - PADDING, -hint_height - padding_bottom - PADDING);
	scroll_down_hint.rect_size = Vector2(hint_width, hint_height);
	scroll_down_hint.modulate.a = transparency;


func _set_textures():
	if is_alt:
		scroll_down_hint.texture = scroll_down_alt_texture;
		scroll_up_hint.texture = scroll_up_alt_texture;
	else:
		scroll_down_hint.texture = scroll_down_texture;
		scroll_up_hint.texture = scroll_up_texture;
