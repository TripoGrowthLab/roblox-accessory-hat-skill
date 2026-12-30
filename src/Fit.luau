-- For a disposable Studio test scene. This ModuleScript performs no network calls.
local Fit = {}

local function number(value, fallback)
    local n = if value == nil then fallback else value
    assert(type(n) == "number" and math.abs(n) < math.huge, "expected a finite number")
    return n
end

local function input(mesh, target, jointName)
    assert(mesh and mesh:IsA("MeshPart"), "select one MeshPart, not a Model")
    assert(mesh.Archivable, "MeshPart must be archivable")
    assert(target and target:IsA("BasePart"), "missing rig part")
    local slot = target:FindFirstChild(jointName)
    assert(slot and slot:IsA("Attachment"), "missing " .. jointName)
    assert(mesh.Size.X > 0 and mesh.Size.Y > 0 and mesh.Size.Z > 0, "invalid mesh size")
    return slot
end

local function handleFrom(mesh, scale)
    local size = mesh.Size * scale
    assert(math.min(size.X,size.Y,size.Z) >= .05 and math.max(size.X,size.Y,size.Z) <= 16, "implausible size in studs")
    local handle = mesh:Clone()
    -- Never carry scripts, old welds, attachments or nested objects into the rig.
    for _, child in handle:GetChildren() do
        if child:IsA("SurfaceAppearance") then
            child:ClearAllChildren()
        else
            child:Destroy()
        end
    end
    handle.Name = "Handle"
    handle.Size = size
    handle.Anchored = false
    handle.Massless = true
    handle.CanCollide = false
    handle.CanTouch = false
    handle.CanQuery = false
    return handle
end

local function show(item, limb, c0, c1, container)
    assert(container, "provide a preview parent outside the avatar")
    local copy = item.Handle:Clone()
    copy.Name = "FitPreview"
    copy.CFrame = limb.CFrame * c0 * c1:Inverse()
    local weld = Instance.new("Weld")
    weld.Name = "FitWeld"
    weld.Part0, weld.Part1 = limb, copy
    weld.C0, weld.C1 = c0, c1
    weld.Parent = copy
    copy.Parent = container
    return copy
end

-- Ratios and offsets below are calibrated for the included hat's local axes.
function Fit.build(mesh, head, options)
    local slot = input(mesh, head, "HatAttachment")
    local opt = options or {}
    local width = number(opt.width, 1.45 * head.Size.X)
    local seat = number(opt.seat, .36)
    local fore = number(opt.fore, .045)
    local yaw = number(opt.yaw, 0)
    assert(width > head.Size.X and width <= 2.2 * head.Size.X, "brim width outside head-fit window")
    assert(seat >= .2 and seat <= .46, "seat must be 0.20 to 0.46 of hat height")
    assert(math.abs(fore) <= .25, "fore offset too large")
    local handle = handleFrom(mesh, width / mesh.Size.X)
    -- Desired pose, expressed in the head's frame. Studio uses -Z as forward.
    local pose = CFrame.new(slot.CFrame.Position)
        * CFrame.Angles(0, math.rad(yaw), 0)
        * CFrame.new(0, (.5 - seat) * handle.Size.Y, fore * handle.Size.Z)
    local mount = Instance.new("Attachment")
    mount.Name = "HatAttachment"
    mount.CFrame = pose:Inverse() * slot.CFrame
    mount.Parent = handle
    handle.CFrame = head.CFrame * pose
    local accessory = Instance.new("Accessory")
    accessory.Name = "TrailHat"
    handle.Parent = accessory
    return accessory, Fit.measure(accessory, head)
end

function Fit.measure(hat, head)
    local h = hat.Handle
    local slot = head.HatAttachment
    local delta = (head.CFrame * slot.CFrame):ToObjectSpace(h.CFrame * h.HatAttachment.CFrame)
    local center = head.CFrame:PointToObjectSpace(h.CFrame.Position)
    local side = (h.Size.X - head.Size.X) / 2 - math.abs(center.X)
    local bottom = center.Y - h.Size.Y / 2 + head.Size.Y / 2
    local aligned = delta.Position.Magnitude < .001 and delta.UpVector.Y > .9999 and delta.RightVector.X > .9999
    -- Axis-aligned bounds are an early warning only. Check the face and hair visually.
    return { ok = aligned and side > 0 and bottom >= 0, offset = delta.Position.Magnitude,
        sideMargin = side, lowestPointAboveChin = bottom, aligned = aligned }
end

function Fit.preview(hat, head, container)
    return show(hat, head, head.HatAttachment.CFrame, hat.Handle.HatAttachment.CFrame, container)
end

function Fit.clear(preview)
    assert(preview and preview.Name == "FitPreview" and preview:FindFirstChild("FitWeld"), "expected the returned preview")
    preview:Destroy()
end

return Fit
