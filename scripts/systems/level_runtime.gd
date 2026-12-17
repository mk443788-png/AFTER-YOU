
class_name LevelRuntime
extends Node2D

var grid: IsometricGrid

var body: AfterYouPlayer
var shadow: AfterYouShadow

var energy_system: ShadowEnergySystem
var shadow_controller: ShadowController
var collision_system: CollisionSystem
var movement_system: MovementSystem


func _ready() -> void:
    initialize_level()


func initialize_level() -> void:
    grid = IsometricGrid.new(12, 10)
    grid.set_origin(
        Vector2(
            get_viewport_rect().size.x / 2.0,
            130.0
        )
    )

    body = AfterYouPlayer.new()
    body.name = "BODY"
    add_child(body)
    body.setup(grid, Vector2i(2, 2))

    shadow = AfterYouShadow.new()
    shadow.name = "SHADOW"
    add_child(shadow)
    shadow.setup(grid, Vector2i(2, 2))
    shadow.visible = false

    energy_system = ShadowEnergySystem.new()
    energy_system.name = "EnergySystem"
    add_child(energy_system)

    shadow_controller = ShadowController.new()
    shadow_controller.name = "ShadowController"
    add_child(shadow_controller)

    collision_system = CollisionSystem.new()
    collision_system.name = "CollisionSystem"
    add_child(collision_system)

    movement_system = MovementSystem.new()
    movement_system.name = "MovementSystem"
    add_child(movement_system)

    movement_system.setup(grid, collision_system)

    shadow_controller.setup(
        body,
        shadow,
        energy_system
    )

    body.moved.connect(_on_body_moved)

    energy_system.shadow_forced_return.connect(
        _on_shadow_forced_return
    )


func _process(_delta: float) -> void:
    if shadow != null and energy_system != null:
        energy_system.set_shadow_moving(shadow.is_moving)


func _on_body_moved(cell: Vector2i) -> void:
    if shadow_controller != null:
        shadow_controller.update_body_position(cell)


func _on_shadow_forced_return() -> void:
    if shadow_controller != null:
        shadow_controller.return_to_body()


func move_active_character(direction: Vector2i) -> bool:
    if shadow_controller == null:
        return false

    if shadow_controller.is_shadow_controlled():
        return movement_system.move_shadow(shadow, direction)

    return movement_system.move_body(body, direction)


func switch_character() -> bool:
    if shadow_controller == null:
        return false

    var result: bool = shadow_controller.switch_control()

    if result:
        shadow.visible = shadow_controller.is_shadow_controlled()

    return result


func return_to_body() -> void:
    if shadow_controller == null:
        return

    shadow_controller.return_to_body()
    shadow.visible = false
