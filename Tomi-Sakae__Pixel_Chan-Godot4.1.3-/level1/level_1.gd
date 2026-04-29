extends Node

@export var canh_mob: PackedScene
var Diem

func _ready():
	new_game()



func game_over():
	Diem = 100
	$HUD.them_diem(Diem)
	get_tree().call_group("mobs", "queue_free")
	$MobTimer.stop()
	$GameTimer.stop()
	$Tg_Diem.stop()
	$LevelTimer.start()
	pass # Replace with function body.

func new_game():
	Diem = 5
	$MobTimer.wait_time = 1
	$MobTimer.start()
	$GameTimer.start()
	$Tg_Diem.start()
	$Player.start($StartPosition.position)
	


func _on_mob_timer_timeout():
	var mob = canh_mob.instantiate()
	
	var vi_tri_mob = get_node("Level1Path/Level1PathSpawn")
	vi_tri_mob.progress_ratio = randf() 
	
	var direction = vi_tri_mob.rotation + PI / 2
	
	mob.position = vi_tri_mob.position
	
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	
	add_child(mob)
	
	pass # Replace with function body.


func _on_game_timer_timeout():
	if $MobTimer.wait_time != 0:
		$MobTimer.wait_time -= 0.1
	pass # Replace with function body.


func _on_level_timer_timeout():
	new_game()
	$LevelTimer.stop()
	pass # Replace with function body.


func _on_tg_diem_timeout():
	Diem -= 1
	$HUD.them_diem(Diem)
	if Diem <= 0:
		get_tree().change_scene_to_file("res://levels/level2/level_2.tscn")
pass # Replace with function body.

	
