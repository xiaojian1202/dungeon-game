# Player Scene Setup Guide

## Step-by-Step Instructions for Godot 4

### 1. Create the Scene Structure

1. **Open Godot** and navigate to `Actors/Player/` folder
2. **Right-click** in the FileSystem dock → **New Scene**
3. **Add a CharacterBody2D node** as the root (this will be your Player)
4. **Rename** the root node to "Player"

### 2. Attach the Script

1. **Select the Player node** (root)
2. Click the **Attach Script** button (paper icon) in the toolbar
3. Set the path to: `res://Actors/Player/Player.gd`
4. Click **Create**

### 3. Add Visual Representation

1. **Add a Sprite2D node** as a child of Player
   - This will display your player sprite
   - For now, you can use a placeholder (colored rectangle or icon)
   - Later, replace with your pixel art sprite

### 4. Add Collision

1. **Add a CollisionShape2D node** as a child of Player
2. **Select the CollisionShape2D node**
3. In the Inspector, click **Shape** → **New RectangleShape2D**
4. **Resize the shape** to match your sprite size (you can drag the handles in the viewport)

### 5. Add Weapon Holder

1. **Add a Node2D node** as a child of Player
2. **Rename it to "WeaponHolder"**
   - This is referenced in your Player.gd script
   - Weapons will be attached here and rotate to face the mouse

### 6. Optional: Add Stats Display (for debugging)

1. **Add a Label node** as a child of Player (optional, for testing)
   - You can display health/armor/energy here during development

### 7. Configure Input Map (if not already done)

1. Go to **Project → Project Settings → Input Map**
2. Ensure these actions exist:
   - `move_left` (A key)
   - `move_right` (D key)
   - `move_up` (W key)
   - `move_down` (S key)
   - `dash` (Space or Shift - you'll implement this later)

### 8. Set Up Collision Layers

1. **Select the Player node**
2. In the Inspector, find **Collision Layer** and **Collision Mask**
3. Set **Collision Layer** to 1 (Player layer)
4. Set **Collision Mask** to include layers for walls/enemies (e.g., 2 for walls, 3 for enemies)

### 9. Save the Scene

1. **Save the scene** as `Player.tscn` in `Actors/Player/` folder
2. The scene should now be ready to use!

## Scene Hierarchy Should Look Like:

```
Player (CharacterBody2D)
├── Sprite2D
├── CollisionShape2D
└── WeaponHolder (Node2D)
```

## Next Steps:

- Add a weapon sprite/visual to WeaponHolder
- Implement dash functionality
- Add health/armor/energy stats system
- Create weapon shooting mechanics


