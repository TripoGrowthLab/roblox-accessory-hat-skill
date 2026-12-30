# From a ChatGPT brief to a fitted TrailHat

## Start with words

Use ChatGPT for proportions, the generation prompt and the import checklist. A chat without a 3D connector cannot create a Roblox asset by itself. Try this request.

```text
Write a 60-word generation prompt for a single rigid explorer hat, no character. Keep the brim separate from the face, the dome rounded and the front badge visible. Follow with a Roblox R15 fitting checklist.
```

## Generate or reuse

Try the [included GLB](../examples/TrailHat.glb) first. For a new mesh, use the [setup request](../README.md) in a compatible agent. With confirmed access and credit approval, use `tripo_text_to_model`, poll for success and export a textured GLB. The [original prompt and settings](run.json) are available. Center the bounds at the object origin. Apply rotation and scale. The file uses +Y up and the badge faces −Z.

## Run a reversible preview

1. In a blank Studio place, create a block R15 rig called `Rig`. Check for `Workspace.Rig.Head.HatAttachment`. If the rig lacks that attachment, switch to a compatible rig. The sample does not add anything to a user's avatar.
2. In Explorer, insert [Fit.rbxmx](../Fit.rbxmx) from file into `ServerStorage`. Alternatively, add one ModuleScript named `Fit` there and replace its contents with [the same source](../src/Fit.luau). Choose only one method.
3. Use Studio's [3D importer](https://create.roblox.com/docs/art/modeling/3d-importer). Keep the test local where the importer allows it. Avoid publishing the model. If the client needs an upload, review the destination before proceeding. If a Model contains a MeshPart, select only that MeshPart. Move the source aside so it cannot obscure the preview.
4. Run the two [Command Bar blocks](../README.md) separately in Edit mode. Inspect the first result before cleanup. `Fit.build` returns an unparented item. `Fit.preview` places one sanitized copy in Workspace and welds it to the chosen limb. The second block removes only that preview.
5. Check the original MeshPart, the visible material and the imported axes. When swapping in new geometry, recompute the fitting ratios. Do not change the rig to hide an incorrect pivot.

## Adjust the fit

The brim spans 1.45 head widths by default. `seat` is measured up from the bottom of the mesh as a fraction of its height. Increasing it lowers the hat. If the hat obscures the eyes, try `{seat = 0.28}` as the third argument of `Fit.build`. If the badge faces the back, try `{yaw = 180}`. Use a front and side view. A passing bounding box does not exclude intersections with hair or ears.

To test in Play mode, first remove the preview. Build a **fresh** item on a test server and use `humanoid:AddAccessory(item)` once on the intended avatar. Inspect the active rigid constraint or weld and confirm that `Fit.measure(item, head)` remains aligned. Do not keep the preview weld on the finished accessory. No fitting or publication to the avatar marketplace is automated.

[Roblox Accessory reference](https://create.roblox.com/docs/reference/engine/classes/Accessory) · [Studio CLI](https://create.roblox.com/docs/studio/cli)


### Local R15 check

For a server-side example, run [the R15 test](results.md#check-a-running-r15-rig). It starts with an empty baseplate and a new R15 humanoid. The preview is removed before equipping the hat. Check the two `HatAttachment` slots for a `RigidConstraint` or weld. A search limited to `AccessoryWeld` can miss a working hat. The server moves only the root so an unattached child cannot pass just by being inside the model.

## Using the task skill

Download this repository, or clone it into a new directory.

```sh
git clone https://github.com/TripoGrowthLab/roblox-accessory-hat-skill.git
```

Open the folder in a coding agent that supports local files and ask it to read [SKILL.md](../SKILL.md) and run only the bundled sample first. To register it permanently, follow your client's skill installation instructions and keep the example files alongside the skill. The Studio connector and this local project are separate installations. A chat that cannot access local files can still help you follow the steps manually.
