extends Node2D

const Art := preload("res://scripts/presentation/world_art.gd")
const UIStyleScript := preload("res://scripts/ui/ui_style.gd")
var flag: Sprite2D
var elapsed := 0.0
var last_frame := -1
var art_folder := "objects"

func _ready() -> void:
	flag = Art.sprite(art_folder + "/flag_a")
	flag.name = "Flag"
	flag.centered = false
	flag.scale = Vector2.ONE * (2.0 if art_folder == "objects" else 1.6)
	_set_frame(0)
	add_child(flag)
	var pole := Marker2D.new()
	pole.name = "Pole"
	add_child(pole)

func _process(delta: float) -> void:
	if not UIStyleScript.motion_enabled(self): return
	elapsed += delta
	var frame := int(elapsed*2.0)%2
	if frame==last_frame: return
	_set_frame(frame)


func _set_frame(frame: int) -> void:
	last_frame = frame
	flag.texture = Art.texture(art_folder + ("/flag_a" if frame == 0 else "/flag_b"))
	# Register each source pole to the cup, independent of the cloth silhouette.
	match art_folder:
		"meadow_03":
			flag.position = -Vector2(13 - frame, 47) * flag.scale
		"snow_12":
			flag.position = -Vector2(10.5, 46) * flag.scale
		_:
			flag.position = Vector2(-4, -70)
