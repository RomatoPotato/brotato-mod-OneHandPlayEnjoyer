extends HBoxContainer

export (Texture) var tab_left_hint_texture;
export (Texture) var tab_left_hint_alt_texture;
export (Texture) var tab_right_hint_texture;
export (Texture) var tab_right_hint_alt_texture;

onready var tab_left_hint = $"%StatsTabLeftHint";
onready var tab_right_hint = $"%StatsTabRightHint";

var is_alt = false;

func _ready():
	_set_textures();


func _set_textures():
	if is_alt:
		tab_left_hint.texture = tab_left_hint_alt_texture;
		tab_right_hint.texture = tab_right_hint_alt_texture;
	else:
		tab_left_hint.texture = tab_left_hint_texture;
		tab_right_hint.texture = tab_right_hint_texture;
