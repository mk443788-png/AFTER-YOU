
class_name GameHUD
extends Control

signal pause_pressed
signal switch_pressed
signal interact_pressed
signal loop_pressed

var current_energy: float = 100.0
var maximum_energy: float = 100.0
var shadow_mode: bool = false
var level_title: String = "THE FIRST LIGHT"

var energy_bar_size: Vector2 = Vector2(180, 12)


func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    queue_redraw()


func set_energy(current: float, maximum: float) -> void:
    maximum_energy = maxf(maximum, 1.0)
    current_energy = clampf(current, 0.0, maximum_energy)
    queue_redraw()


func set_shadow_mode(active: bool) -> void:
    shadow_mode = active
    queue_redraw()


func set_level_title(title: String) -> void:
    level_title = title
    queue_redraw()


func _draw() -> void:
    var font: Font = ThemeDB.fallback_font

    draw_string(
        font,
        Vector2(30, 42),
        level_title,
        HORIZONTAL_ALIGNMENT_LEFT,
        -1,
        22,
        Color(0.85, 0.9, 0.92)
    )

    if shadow_mode:
        var ratio: float = current_energy / maximum_energy

        draw_rect(
            Rect2(30, 65, energy_bar_size.x, energy_bar_size.y),
            Color(0.15, 0.18, 0.22, 0.9)
        )

        draw_rect(
            Rect2(
                30,
                65,
                energy_bar_size.x * ratio,
                energy_bar_size.y
            ),
            Color(0.25, 0.8, 0.85, 1.0)
        )


func request_pause() -> void:
    pause_pressed.emit()


func request_switch() -> void:
    switch_pressed.emit()


func request_interact() -> void:
    interact_pressed.emit()


func request_loop() -> void:
    loop_pressed.emit()
