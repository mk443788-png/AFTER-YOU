
class_name MechanismLink
extends Node

@export var source_path: NodePath
@export var target_path: NodePath

@export_enum("activate", "deactivate", "toggle")
var action: String = "activate"

var source: Node
var target: Node


func _ready() -> void:
    source = get_node_or_null(source_path)
    target = get_node_or_null(target_path)


func trigger() -> bool:
    if not is_instance_valid(target):
        return false

    match action:
        "activate":
            if target.has_method("activate"):
                target.call("activate")
            elif target.has_method("open_gate"):
                target.call("open_gate")
            elif target.has_method("open_door"):
                target.call("open_door")
            else:
                return false

        "deactivate":
            if target.has_method("deactivate"):
                target.call("deactivate")
            elif target.has_method("close_gate"):
                target.call("close_gate")
            elif target.has_method("close_door"):
                target.call("close_door")
            else:
                return false

        "toggle":
            if target.has_method("interact"):
                target.call("interact")
            else:
                return false

        _:
            return false

    return true
