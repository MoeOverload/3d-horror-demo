# Run from the project directory with Godot's --headless --script option.
# This writes scenes/navigation/world_navigation.tres.
extends SceneTree

const WORLD_PATH := "res://scenes/world.tscn"
const NAVIGATION_PATH := "res://scenes/navigation/world_navigation.tres"


func _initialize() -> void:
    bake_world.call_deferred()


func bake_world() -> void:
    var world: Node3D = load(WORLD_PATH).instantiate()
    root.add_child(world)
    current_scene = world
    world.get_node("Player").set_physics_process(false)
    world.get_node("zombieNurse").set_physics_process(false)

    var region: NavigationRegion3D = world.get_node("NavigationRegion3D")
    if not region.global_transform.is_equal_approx(Transform3D.IDENTITY):
        push_error("The world navigation region must have an identity transform.")
        quit(1)
        return

    # Parse from the world root so every room and doorway threshold is included.
    var mesh: NavigationMesh = region.navigation_mesh.duplicate(true)
    var source := NavigationMeshSourceGeometryData3D.new()
    NavigationServer3D.parse_source_geometry_data(mesh, source, world)
    mesh.clear()
    NavigationServer3D.bake_from_source_geometry_data(mesh, source)
    if mesh.get_polygon_count() == 0:
        push_error("Navigation bake produced no polygons.")
        quit(1)
        return

    var result := ResourceSaver.save(mesh, NAVIGATION_PATH)
    print("Navigation bake: ", mesh.get_polygon_count(), " polygons, save result ", result)
    quit(0 if result == OK else 1)
