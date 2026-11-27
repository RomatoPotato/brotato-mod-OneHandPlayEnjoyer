extends Node

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";

func _init():
	var full_dir = ModLoaderMod.get_unpacked_dir().plus_file(MOD_DIR_NAME)
	var ext_dir = full_dir.plus_file("extensions");
	
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/item_description.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/base_shop.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/item_popup.gd"))
