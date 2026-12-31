extends CharacterBody3D
const RigScript = preload("res://scripts/character_rig.gd")
const SPEED := 6.0
const SPRINT := 10.0
const JUMP := 5.0
var yaw := 0.0
var pitch := -0.25
var pivot: Node3D

func _ready() -> void:
 name = "Player"
 var body := MeshInstance3D.new()
 var capsule := CapsuleMesh.new()
 capsule.radius = 0.35
 capsule.height = 1.7
 body.mesh = capsule
 body.position.y = 0.9
 add_child(body)
 body.visible = false
 var expression := RigScript.new()
 expression.configure("protagonist","jacket","short")
 expression.name = "Expression"
 add_child(expression)
 var collision := CollisionShape3D.new()
 var shape := CapsuleShape3D.new()
 shape.radius = 0.35
 shape.height = 1.7
 collision.shape = shape
 collision.position.y = 0.9
 add_child(collision)
 pivot = Node3D.new()
 pivot.position.y = 1.5
 add_child(pivot)
 var camera := Camera3D.new()
 camera.position = Vector3(0, 1.2, 4.5)
 camera.current = true
 pivot.add_child(camera)

func _unhandled_input(event: InputEvent) -> void:
 if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
  yaw -= event.relative.x * 0.003
  pitch = clamp(pitch - event.relative.y * 0.003, -1.1, 0.5)
  rotation.y = yaw
  pivot.rotation.x = pitch

func _physics_process(delta: float) -> void:
 if get_parent().get("cinematic") != null and get_parent().cinematic.active:
  velocity = Vector3.ZERO
  return
 if not is_on_floor():
  velocity.y -= 18.0 * delta
 if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
  velocity.y = JUMP
 var axis := Vector2.ZERO
 if Input.is_key_pressed(KEY_A): axis.x -= 1
 if Input.is_key_pressed(KEY_D): axis.x += 1
 if Input.is_key_pressed(KEY_W): axis.y -= 1
 if Input.is_key_pressed(KEY_S): axis.y += 1
 axis = axis.normalized()
 var direction := (transform.basis * Vector3(axis.x, 0, axis.y)).normalized()
 var speed := SPRINT if Input.is_key_pressed(KEY_SHIFT) else SPEED
 velocity.x = direction.x * speed
 velocity.z = direction.z * speed
 move_and_slide()
 var rig := get_node_or_null("Expression")
 if rig != null: rig.set_movement(Vector2(velocity.x,velocity.z).length(),is_on_floor())
