extends CharacterBody3D

@onready var left_fist: Node3D = $LeftFist
@onready var right_fist: Node3D = $RightFist

@onready var head: Node3D = $Head

@onready var timer: Timer = $Timer

const INDICATOR_SQUARE_C = preload("uid://d3tbpdntnjfh3")

var target : Node3D
var count : int = 0

func _ready() -> void:
	var player_nodes : Array = get_tree().get_nodes_in_group("player")
	target = player_nodes[0]

func _process(_delta) -> void:
	pass

func _on_timer_timeout() -> void:
	if !target:
		return

	var target_pos : Vector2 = Vector2(target.global_position.x,target.global_position.z)
	count += 1
	var fist = left_fist if count % 2 == 0 else right_fist
	if count % 3 == 0:
		fist_clap(right_fist, left_fist)
	else:
		fist_slam(fist,target_pos)

func fist_slam(fist:Node3D, target_pos:Vector2) -> void:
	if !fist or !target_pos:
		return
	
	fist.attacking = true
	
	var indicator_inst : Node3D = INDICATOR_SQUARE_C.instantiate()
	self.get_tree().root.add_child(indicator_inst)
	indicator_inst.global_position = Vector3(target_pos.x,0.1,target_pos.y)
	indicator_inst.scale = Vector3(2,2,2)
	
	var tween = create_tween().set_ease(Tween.EASE_OUT_IN)
	tween.tween_property(fist, "global_position", Vector3((target_pos.x+fist.global_position.x)/2,4,(target_pos.y+fist.global_position.z)/2), 0.5)
	tween.tween_property(fist, "global_position", Vector3(target_pos.x,0,target_pos.y), 0.5)
	await tween.finished
	
	fist.attacking = false
	indicator_inst.queue_free()

func fist_clap(r_fist:Node3D, l_fist:Node3D) -> void:
	if !r_fist or !l_fist:
		return
	
	r_fist.attacking = true
	l_fist.attacking = true
	
	var r_pos : Vector2 = Vector2(r_fist.global_position.x, r_fist.global_position.z)
	var l_pos : Vector2 = Vector2(l_fist.global_position.x, l_fist.global_position.z)

	var mid : Vector2 = (r_pos+l_pos) / 2

	var r_tween = create_tween().set_ease(Tween.EASE_OUT_IN)
	r_tween.tween_property(r_fist, "global_position", Vector3(mid.x,0,mid.y), 0.5)
	r_tween.tween_property(r_fist, "global_position", Vector3((r_pos.x+mid.x)/2,0,(r_pos.y+mid.y)/2),0.5)
	
	var l_tween = create_tween().set_ease(Tween.EASE_OUT_IN)
	l_tween.tween_property(l_fist, "global_position", Vector3(mid.x,0,mid.y), 0.5)
	l_tween.tween_property(l_fist, "global_position", Vector3((l_pos.x+mid.x)/2,0,(l_pos.y+mid.y)/2), 0.5)

	await r_tween.finished
	await l_tween.finished

	r_fist.attacking = false
	l_fist.attacking = false
