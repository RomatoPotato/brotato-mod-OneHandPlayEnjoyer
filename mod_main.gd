extends Node

const MOD_DIR_NAME = "RomatoPotato-OneHandPlayEnjoyer";

func _init():
	var full_dir = ModLoaderMod.get_unpacked_dir().plus_file(MOD_DIR_NAME)
	var ext_dir = full_dir.plus_file("extensions");
	
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/global/focus_emulator.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/global/carousel.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/item_description.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/shop.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/base_shop.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/item_popup.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/coop_item_popup.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/stats_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/shop/coop_shop_player_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/ingame/character_panel_ui.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/ingame/ingame_main_menu.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/ingame/upgrades_ui.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/ingame/coop_upgrades_ui_player_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/ingame/upgrades_ui_player_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/character_selection.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/weapon_selection.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/difficulty_selection/difficulty_selection.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/end_run.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/coop_end_run_player_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/run/challenge_and_reward_ui.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/pages/menu_profile.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/pages/menu_options.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/menus/pages/menu_codex.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("ui/hud/ui_better_tab_container.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("singletons/coop_service.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("singletons/ui_service.gd"))
	ModLoaderMod.install_script_extension(ext_dir.plus_file("singletons/input_service.gd"))
