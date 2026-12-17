
class_name IsometricGrid
extends RefCounted

const TILE_WIDTH: float = 64.0
const TILE_HEIGHT: float = 32.0

var grid_width: int
var grid_height: int
var origin: Vector2 = Vector2.ZERO


func _init(width: int = 12, height: int = 10) -> void:
    grid_width = maxi(1, width)
    grid_height = maxi(1, height)


# Grid koordinatını izometrik ekran koordinatına dönüştürür.
func map_to_screen(cell: Vector2i) -> Vector2:
    var screen_x: float = (cell.x - cell.y) * TILE_WIDTH / 2.0
    var screen_y: float = (cell.x + cell.y) * TILE_HEIGHT / 2.0

    return origin + Vector2(screen_x, screen_y)


# Ekran koordinatını grid koordinatına dönüştürür.
func screen_to_map(position: Vector2) -> Vector2i:
    var local_position: Vector2 = position - origin

    var grid_x: float = (
        local_position.x / (TILE_WIDTH / 2.0)
        + local_position.y / (TILE_HEIGHT / 2.0)
    ) / 2.0

    var grid_y: float = (
        local_position.y / (TILE_HEIGHT / 2.0)
        - local_position.x / (TILE_WIDTH / 2.0)
    ) / 2.0

    return Vector2i(roundi(grid_x), roundi(grid_y))


# Grid sınır kontrolü.
func is_inside(cell: Vector2i) -> bool:
    return (
        cell.x >= 0
        and cell.y >= 0
        and cell.x < grid_width
        and cell.y < grid_height
    )


# İki hücre arasındaki Manhattan mesafesi.
func get_distance(a: Vector2i, b: Vector2i) -> int:
    return absi(a.x - b.x) + absi(a.y - b.y)


# İzometrik derinlik değeri.
func get_depth(cell: Vector2i) -> int:
    return cell.x + cell.y


# Grid boyutunu güncelle.
func set_grid_size(width: int, height: int) -> void:
    grid_width = maxi(1, width)
    grid_height = maxi(1, height)


# Grid başlangıç noktasını ayarla.
func set_origin(position: Vector2) -> void:
    origin = position


# Dört yönlü komşu hücreleri döndür.
func get_neighbors(cell: Vector2i) -> Array[Vector2i]:
    var neighbors: Array[Vector2i] = [
        cell + Vector2i(1, 0),
        cell + Vector2i(-1, 0),
        cell + Vector2i(0, 1),
        cell + Vector2i(0, -1)
    ]

    var valid_neighbors: Array[Vector2i] = []

    for neighbor in neighbors:
        if is_inside(neighbor):
            valid_neighbors.append(neighbor)

    return valid_neighbors
