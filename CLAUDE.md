# HexaTest - Strategy Game Project

## Project Overview
A 3D hex-based strategy game combining elements from **Age of Empires** (real-time resource gathering, base building, military units) and **Civilization** (hex grid, tech tree, turn/phase mechanics, empire management). Built with **Godot 4.6**. Isometric/top-down 3D perspective with manual map building (procedural generation planned for later).

## Technical Stack
- **Engine**: Godot 4.6 (GL Compatibility renderer)
- **Physics**: Jolt Physics
- **Primary Language**: GDScript
- **Future Optimization**: C# scripts for performance-critical systems (pathfinding, AI, large-scale computations)
- **Project Path**: `/Users/jpriou/Desktop/Godot/hexatest/hexalearn/`

## Current Status
**Phase 1 - LEARNING MODE (Lesson 7)**: Interactivity & Input
- **Focus**: Learning mouse input, raycasting, and hex selection
- **Approach**: Manual step-by-step learning with user writing all code
- **Current**: Raycasting working, detecting hex clicks - now need to identify which hex and highlight it
- **Goal**: Get comfortable with Godot fundamentals before building game features

### Progress This Session:
- ✓ Raycasting implemented - clicks on hexagons are detected
- ✓ StaticBody3D and CollisionShape3D added for physics detection
- ✓ Fixed positioning so hexagons align edge-to-edge
- ⧖ Next: Identify which hex was clicked and highlight it with different color

## Completed Lessons

### ✓ Lesson 1: 3D Scene Basics
- ✓ Created Node3D root node and scene tree structure
- ✓ Added Camera3D and positioned it (isometric view)
- ✓ Added DirectionalLight3D (sun) to light the scene
- ✓ Verified 3D scene renders correctly

### ✓ Lesson 2: Creating 3D Geometry
- ✓ Created hexagon mesh using GDScript (ArrayMesh)
- ✓ Understood Vector3 coordinate system
- ✓ Created vertices (7 total: 6 corners + 1 center) and indices (6 triangles)
- ✓ Displayed mesh in scene (grey hexagon)

### ✓ Lesson 3: Materials and Colors
- ✓ Created StandardMaterial3D
- ✓ Assigned albedo color to material
- ✓ Applied material to mesh
- ✓ Added green color to hexagons

### ✓ Lesson 4: Multiple Objects & Hex Grid Layout
- ✓ Created multiple hexagons using a function
- ✓ Positioned them using Vector3 and grid coordinates
- ✓ Implemented hex grid layout with row offsets (pointy-topped hexagons)
- ✓ Learned about parent/child node relationships
- ✓ Fine-tuned spacing (1.5 * hex_size) for perfect edge alignment

### ✓ Lesson 5: GDScript Fundamentals
- ✓ Understood `@export` variables
- ✓ Used `enums` for terrain types (GRASS, FOREST, MOUNTAIN, WATER, DESERT)
- ✓ Created terrain colors mapped to enum types (Dictionary)
- ✓ Made hex color and grid size changeable from Inspector
- ✓ Learned about variables and control flow

### ✓ Lesson 6: Arrays & Dictionaries
- ✓ Understood Arrays for storing lists of data
- ✓ Used Dictionaries for key-value pairs (like terrain → color mapping)
- ✓ Stored hex metadata (terrain type, position, mesh references)
- ✓ Retrieved and accessed data efficiently
- ✓ Created getter/setter functions for hex data
- ✓ Stored mesh references to update colors without recreation

### → Lesson 7: Interactivity & Input (In Progress)
- ✓ Learn about `_input()` callback
- ✓ Implement mouse click detection
- ✓ Learn raycasting to detect hex clicks (using PhysicsRayQueryParameters3D)
- ✓ Added StaticBody3D and CollisionShape3D for physics detection
- ✓ Fixed hex positioning with parent/child relationships
- [ ] Figure out which hex was clicked (need to map collision result to grid position)
- [ ] Highlight selected hexagon with different color

### Lesson 8: Game Manager and Scene Organization
- [ ] Create HexGrid manager script to manage all hexes
- [ ] Organize hexes in a data structure
- [ ] Understand signals for node communication
- [ ] Create GameManager autoload for global state

## Key Godot Concepts

### Node3D
- Base class for all 3D objects
- Every 3D element extends from Node3D
- Positioned using Position property (X, Y, Z coordinates)

### Camera3D
- Controls what the player sees
- Position: where the camera is
- Rotation: which direction it's looking
- Only one camera can be "Current" at a time

### DirectionalLight3D
- Sun-like light that affects all objects
- Can be positioned anywhere and has rotation
- Without light, 3D objects appear completely black

### MeshInstance3D
- The node that actually displays 3D geometry
- Has a Mesh property (the geometry)
- Has Material Override property (the colors/textures)

### ArrayMesh
- Way to create custom 3D geometry in code
- Uses vertices (points in 3D space)
- Uses indices (which vertices form triangles)
- Triangles are the basic building block of 3D meshes

### Material3D / StandardMaterial3D
- Defines how a surface looks
- Properties: albedo_color, metallic, roughness, etc.
- Applied to mesh surfaces

## Project Structure
```
hexagones/
  scenes/
    main/           # Main game scene
    map/            # Hex tile scenes
    ui/             # HUD, menus
    units/          # Unit scenes
    buildings/      # Building scenes
    camera/         # Camera scene
  scripts/
    core/           # Game managers
    map/            # Hex grid logic
    units/          # Unit behavior
    buildings/      # Building logic
    resources/      # Resource management
    ai/             # AI logic
    ui/             # UI scripts
  assets/
    meshes/         # 3D models
    materials/      # Material files
    textures/       # Texture images
    audio/          # Sound files
    fonts/          # UI fonts
    shaders/        # Shader files
  data/             # Game data (JSON)
```

## Notes
- Learning Godot fundamentals is the priority, not rushing to game features
- Each lesson builds on the previous one, understanding is key
- Test changes frequently in the editor
- User writes all code to build real understanding
- Current project location: `hexatest/hexalearn/` (restarted with learning focus)
- Main learning script: `scripts/core/test_hexagon.gd`

## What We've Built So Far
- ✓ Pointy-topped hex grid (dynamic size via @export variables)
- ✓ Hexagons created using ArrayMesh (vertices + indices = triangles)
- ✓ Colors dynamically set based on enums and color mapping (Dictionary)
- ✓ Hexagon positioning logic with row offsets for perfect edge-to-edge alignment
- ✓ Grid size configurable via @export variables (grid_width, grid_height, hex_size)
- ✓ Support for 5 terrain types with different colors
- ✓ 2D array system to store and manage hex data (hex_grid and hex_meshes)
- ✓ Getter/setter functions for hex terrain data
- ✓ Efficient color updates without mesh recreation
- ✓ Physics detection - StaticBody3D and CollisionShape3D for raycasting
- ✓ Mouse click detection and raycasting - hexes respond to clicks in console

## Next Priorities
1. **Lesson 7 (Current)**: Complete interactivity - identify and highlight clicked hex
   - Map raycast collision result to grid coordinates
   - Store reference to currently selected hex
   - Highlight selected hex with bright color (white or yellow)
   - Deselect previous hexagon
   - Reset color when clicking elsewhere

2. **Lesson 8**: Create proper HexGrid manager
   - Refactor code to separate hex management from rendering
   - Create a dedicated HexGrid class/script
   - Query hex data by coordinates

3. **Future**: Advanced features
   - Fog of war system
   - Unit movement on hex grid
   - Building placement
   - Resource management
