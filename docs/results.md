# What was checked

**English** · [简体中文](results.zh.md)

**A centered hat can still cover the face.** Check the connection and the fit separately. Our oversized control aligned with the correct attachment, yet the lowest point ended up 0.327 studs below the chin.

| Symptom | First check |
| --- | --- |
| Hat stays behind when the character moves | Check the active connection between the handle and the head. The [R15 run](r15.json) used a rigid constraint. A search for a weld alone missed it. |
| Hat follows but clips the face | Compare brim width and seat with the [fit measurements](report.json), then inspect the avatar in profile. |
| Test passes, hair still intersects | Use the target head and hairstyle in a disposable scene. The fixture checks bounds and placement only. |

## Fit measurements

The centered picture shows a naive attachment at the geometric center. The fitted view uses a 2 × 1 × 1 stud head, a 2.9 stud brim, a seat of 0.36 and a fore offset of 0.045. The lowest mesh point is about 0.232 studs above the bottom of the head. The 0.45 stud side margin measures bounding-box overhang. It is not the clearance inside the crown.

The separate numeric negative control widens the hat to 4.1 studs and changes the seat to 0.44. The attachment still aligns but the lowest point is 0.327 studs below the chin. The check rejects it.

[Recorded Lune values](report.json) · [Center](center.jpg) · [Fit](fit.jpg)

## Reproduce

Run [Lune 0.11.2](https://lune-org.github.io/docs/) from the project root.

```sh
lune run tests/run.luau
```

The test constructs a MeshPart with the dimensions measured from the included GLB. It checks a rotated limb, yaw adjustments, attachment error below 0.001 studs, script removal, preservation of the source and its surface material, cleanup, a missing slot and a deliberately displaced handle. Lune also serializes and reloads the result, then compares the packaged ModuleScript with the readable source. Use `--write` only to regenerate Fit.rbxmx and the report.

The same cases passed in Roblox Studio 0.751.0.7511608 using the official RunScript CLI with a blank baseplate. [The native test](../tests/native.luau) reads all position and index data from the example via the wrapper, reconstructs 4,954 triangles as an EditableMesh, creates the MeshPart and verifies fit, weld and cleanup. This first test excludes textures and uses a test limb. It makes no external asset upload.

```text
PASS_RESULT 0.751.0.7511608 TrailHat 4954 true 4.76837158203125e-07 false
```

The last three values show fit success, joint error in studs, and the rejected bad control. To run the shared test body with Studio, supply the executable path to [the optional Python wrapper](../tests/studio.py).

```sh
python3 tests/studio.py "/Applications/RobloxStudio.app/Contents/MacOS/RobloxStudio"
```

## Check a running R15 rig

We equipped the hat with [Humanoid:AddAccessory](https://create.roblox.com/docs/reference/engine/classes/Humanoid#AddAccessory) on a temporary Studio server. Studio 0.751.0.7511608 created an `AccessoryRigidConstraint` (RigidConstraint) at `HatAttachment`. A weld-only check initially missed this connection. The active joint was a rigid constraint between the two attachments.

```sh
python3 tests/studio.py "/Applications/RobloxStudio.app/Contents/MacOS/RobloxStudio" --r15
```

Use a trusted checkout. Adjust the executable path for your system. This optional check creates a server script in a blank place and runs it with [StudioTestService](https://create.roblox.com/docs/reference/engine/classes/StudioTestService). It needs local Studio access to Run mode, R15 rig creation and editable meshes. It does not open or publish your project.

[Measured output](r15.json) · [Server assertions](../tests/r15.luau) · [Mesh reconstruction](../tests/mesh.luau)

- Move the loose handle 0.25 studs. The fit check must reject it.
- Clear the preview, equip on a fresh R15 rig and require a direct connection to the intended limb.
- Change the root position and yaw three times. The limb must follow and the attachment error must stay below 0.001 studs. The largest measured error after a move was 9.54e-07 studs.
- Destroy the test rig and check that the original source mesh is still anchored in the scene.

The export came from Tripo Studio MCP in Codex. The ChatGPT prompt is a suggested workflow. The images are Blender renders of the real mesh on simple stand-ins. The R15 test uses a generated humanoid. It excludes the interactive importer, body-specific clipping, player inventory, networked animation and marketplace approval. No user project was published.

## Measure the actual GLB

[Dimensions and estimates](geometry.json) come directly from the [mesh measurement](../tests/measure.py). To repeat them in a disposable Python environment, run the following commands. Inspect your own centered, trusted GLB by appending its path to the second command.

```sh
python -m pip install numpy trimesh
python tests/measure.py
```

The sample has one mesh, centered bounds and Y up. Recheck orientation and scale in Studio. Use the estimates as a starting point and fit the actual avatar visually.
