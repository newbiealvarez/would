-- Create a PostEffect (Color Correction)
local PostEffect = Instance.new("PostEffect")
PostEffect.Name = "ColorCorrectionEffect"
PostEffect.Parent = game.Lighting

PostEffect.Enabled = true
PostEffect.ColorCorrection.Enabled = true
PostEffect.ColorCorrection.Brightness = 0.5
PostEffect.ColorCorrection.Contrast = 1.4
PostEffect.ColorCorrection.Saturation = 1.3

-- Optional: Add Blur effect for better focus
local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Parent = game.Lighting
BlurEffect.Size = 5

-- Create a reflective "puddle" or wet surface part
local puddlePart = Instance.new("Part")
puddlePart.Name = "PuddlePart"
puddlePart.Size = Vector3.new(20, 1, 20)  -- Adjust size to create a large puddle
puddlePart.Position = Vector3.new(0, 0.5, 0)  -- Adjust position for the puddle
puddlePart.Anchored = true
puddlePart.CanCollide = false
puddlePart.Material = Enum.Material.SmoothPlastic -- This will give a shiny surface
puddlePart.Color = Color3.fromRGB(255, 255, 255)  -- White color for reflections
puddlePart.Reflectance = 0.6  -- Reflection intensity, set higher for stronger reflections
puddlePart.Transparency = 0.1 -- Slight transparency to make it look more like a puddle
puddlePart.Parent = workspace

-- Optional: Add a smooth texture for extra realism
local mesh = Instance.new("SpecialMesh")
mesh.Parent = puddlePart
mesh.MeshType = Enum.MeshType.Sphere  -- You can change the mesh type for desired visual effect
mesh.Scale = Vector3.new(1, 1, 1)

-- Optional: Add some small visual effects like grass or dirt on top of the puddle
local grass = Instance.new("Part")
grass.Size = Vector3.new(0.5, 0.1, 0.5)
grass.Position = Vector3.new(0, 0.6, 0)
grass.Anchored = true
grass.Material = Enum.Material.SmoothPlastic
grass.Color = Color3.fromRGB(0, 255, 0)  -- Green color for grass
grass.Parent = workspace
