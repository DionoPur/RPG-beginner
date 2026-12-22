extends Node
var player_current_attack=false
var current_scene="world"
var transition_scenes = false
var player_exit_cliffside_posx = 0
var player_exit_cliffside_posy = 0
var player_start_cliffside_posx = 0
var player_start_cliffside_posy = 0
func finish_changing_scenes():
    if transition_scenes==true:
        transition_scenes=false
        if current_scene=="world":
            current_scene=="cliffside"
        else:
            current_scene="world"