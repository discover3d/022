extends CharacterBody2D

# Constants
const ANIMATIONS: Dictionary = {
	"DOWN_IDLE": "Down_Idle",
	"RIGHT_IDLE": "Right_Idle",
	"UP_IDLE": "Up_Idle",
	"DOWN_RUN": "Down_Run",
	"RIGHT_RUN": "Right_Run",
	"UP_RUN": "Up_Run"
}

# Variables
var speed: float = 100.0
var dialogic_started: bool = false
var can_toggle_inventory: bool = true
var inventory_toggled: bool = false
var direction: Vector2 = Vector2.ZERO

# References
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var assistant: Node2D = get_tree().get_first_node_in_group("Assistant")
@onready var inventory: Control = $CanvasLayer/InventoryUI
@onready var objective_label: Control = $CanvasLayer/ObjectiveLabel
@onready var objective_text: RichTextLabel = $CanvasLayer/ObjectiveLabel/ContentPanel/ObjectiveText
@onready var heat_bar: Control = $CanvasLayer/HeatBar
@onready var debug_label: Label = $CanvasLayer/DebugLabel
@onready var state_machine: PlayerStateMachine

# Exports
@export var debug_mode: bool = false

func _ready() -> void:
	Grok.register_player(self)
	collision_layer = LLM.player_layer
	collision_mask = LLM.world_layer | LLM.enemy_layer | LLM.npc_layer | LLM.assistant_layer | LLM.object_layer
	state_machine = PlayerStateMachine.new()
	add_child(state_machine)
	state_machine.init(self)
	state_machine.set_active(true)

	IdManager.add_item("01", inventory)
		
	debug_label.visible = debug_mode

	heat_bar.visible = true

func _process(_delta: float) -> void:
	check_heat()
	if debug_mode:
		_setup_debug_label()

func _physics_process(delta: float) -> void:
	direction.x = Input.get_axis("LEFT", "RIGHT")
	direction.y = Input.get_axis("UP", "DOWN")
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		velocity = direction * speed
		state_machine.update(delta)
	else:
		velocity = Vector2.ZERO
		state_machine.update(delta)
	if velocity.x != 0 or velocity.y != 0 or velocity.x != 0 and velocity.y != 0:
		SoundManager.set_music_volume(0.05)
		SoundManager.play_music(load("res://assets/SFX/Run/run.wav"))
		heat_bar.fill_anisprotic(5.0)
	else:
		SoundManager.stop_music()
		heat_bar.stop_fill_anisprotic()
	move_and_slide()

func check_heat() -> void:
	if heat_bar._current_heat == heat_bar.max_heat:
		die()

func die() -> void:
	SceneManager.reload_scene()

func _setup_debug_label() -> void:
	var current_quest_name = "None"
	current_quest_name = QuestManager.enter_rv_quest.quest_name
		
	var position_text = "Position: (" + str(int(global_position.x)) + ", " + str(int(global_position.y)) + ")"
	var velocity_text = "Velocity: (" + str(int(velocity.x)) + ", " + str(int(velocity.y)) + ")"
	var direction_text = "Direction: (" + str(direction.x) + ", " + str(direction.y) + ")"
	
	debug_label.text = (
		"FPS: " + str(Engine.get_frames_per_second()) + "\n" +
		"Current Heat: " + str(heat_bar._current_heat) + "/" + str(heat_bar.max_heat) + "\n" +
		"Current Objective: " + current_quest_name + "\n" +
		position_text + "\n" +
		velocity_text + "\n" +
		direction_text
	)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("INTERACT") and can_toggle_inventory:
		inventory_toggled = !inventory_toggled
		inventory.toggle_inventory()
	if event.is_action_released("reload_scene"):
		die()
	if event.is_action_released("DEBUG"):
		debug_mode = !debug_mode
		debug_label.visible = debug_mode

func show_objective(text: String, duration: float = 5.0) -> void:
	objective_text.text = text
	
	var animation_player = objective_label.get_node("AnimationPlayer")
	animation_player.stop()
	animation_player.play("appear")
	
	var pulse_player = objective_label.get_node("PulseAnimationPlayer")
	pulse_player.stop()
	pulse_player.play("pulse")
	
	if duration > 0:
		await get_tree().create_timer(duration).timeout
		hide_objective()
		
func hide_objective() -> void:
	var animation_player = objective_label.get_node("AnimationPlayer")
	animation_player.stop()
	animation_player.play("disappear")
	
	var pulse_player = objective_label.get_node("PulseAnimationPlayer")
	pulse_player.stop()

func show_styled_objective(title: String, content: String, duration: float = 5.0) -> void:
	var bbcode_text = "[color=#ffdd44]" + title + "[/color]\n" + content
	show_objective(bbcode_text, duration)
	
func complete_objective(hide_after: float = 3.0) -> void:
	var pulse_player = objective_label.get_node("PulseAnimationPlayer")
	pulse_player.stop()
	
	var animation_player = objective_label.get_node("AnimationPlayer")
	animation_player.stop()
	animation_player.play("complete")

	$CanvasLayer/ObjectiveLabel/IconContainer/Icon.text = "✓"
	$CanvasLayer/ObjectiveLabel/TitleLabel.text = "OBJECTIVE COMPLETED"
	
	if hide_after > 0:
		await get_tree().create_timer(hide_after).timeout
		hide_objective()
		$CanvasLayer/ObjectiveLabel/IconContainer/Icon.text = "!"
		$CanvasLayer/ObjectiveLabel/TitleLabel.text = "OBJECTIVE TO COMPLETE"

func hide_ui(boolean: bool) -> void:
	if boolean == true:
		objective_label.hide(); objective_text.hide(); heat_bar.hide(); debug_label.hide(); if inventory.visible == true: inventory.hide()
	else:
		objective_label.show(); objective_text.show(); heat_bar.show(); debug_label.show()
