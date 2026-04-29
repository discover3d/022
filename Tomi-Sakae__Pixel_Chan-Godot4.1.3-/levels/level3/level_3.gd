extends Node

@export var canh_mob_lvl3: PackedScene
var thoiGianHoanThanh


func _ready():
	$HUD.ten_man(3)
	new_game()



func game_over():
	thoiGianHoanThanh = 100
	$HUD.them_diem(thoiGianHoanThanh)
	get_tree().call_group("mobs", "queue_free")
	$MobTimer.stop()
	$GameTimer.stop()
	$Tg_Diem.stop()
	$LevelTimer.start()
	pass # Replace with function body.

func new_game():
	thoiGianHoanThanh = 100
	$MobTimer.wait_time = 1
	$MobTimer.start()
	$GameTimer.start()
	$Tg_Diem.start()
	$Player.start($StartPosition.position)
	


func _on_mob_timer_timeout():
	for n in 2:
		var mob = canh_mob_lvl3.instantiate()
		
		var vi_tri_mob = get_node("Level3Path/Level3PathSpawn")
		vi_tri_mob.progress_ratio = randf() 
		
		var direction = vi_tri_mob.rotation + PI / 2
		
		mob.position = Vector2(randf_range(100.0, 1000.0), randf_range(50.0, 200.0))
		
		direction += randf_range(-PI / 4, PI / 4)
		mob.rotation = direction
		
		var velocity = Vector2(randf_range(250.0, 500.0), 0.0)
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
	thoiGianHoanThanh -= 1
	$HUD.them_diem(thoiGianHoanThanh)
	pass # Replace with function body.
