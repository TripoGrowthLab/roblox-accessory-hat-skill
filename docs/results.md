# What was checked

The centered picture shows a naive attachment at the geometric center. The fitted view uses a 2 × 1 × 1 stud head, a 2.9 stud brim, a seat of 0.36 and a fore offset of 0.045. The lowest mesh point is about 0.232 studs above the bottom of the head. The 0.45 stud side margin measures bounding-box overhang. It is not the clearance inside the crown.

The separate numeric negative control widens the hat to 4.1 studs and changes the seat to 0.44. The attachment still aligns but the lowest point is 0.327 studs below the chin. The check rejects it.

[Recorded Lune values](report.json) · [Center](center.jpg) · [Fit](fit.jpg)

## Reproduce

Run [Lune 0.11.2](https://lune-org.github.io/docs/) from the project root.

```sh
lune run tests/run.luau
```

The test constructs a MeshPart with the dimensions measured from the included GLB. It checks a rotated limb, yaw adjustments, attachment error below 0.001 studs, script removal, preservation of the source and its surface material, cleanup, a missing slot and a deliberately displaced handle. Lune also serializes and reloads the result, then compares the packaged ModuleScript with the readable source. Use `--write` only to regenerate Fit.rbxmx and the report.

The same cases passed in Roblox Studio 0.751.0.7511608 using the official RunScript CLI with a blank baseplate. [The native test](../tests/native.luau) reads all position and index data from the example via the wrapper, reconstructs 4,954 triangles as an EditableMesh, creates the MeshPart and verifies fit, weld and cleanup. The native geometry check excludes textures and uses a test limb. It makes no external asset upload.

```text
PASS_RESULT 0.751.0.7511608 TrailHat 4954 true 4.76837158203125e-07 false
```

The last three values show fit success, joint error in studs, and the rejected bad control. To run the shared test body with Studio, supply the executable path to [the optional Python wrapper](../tests/studio.py).

```sh
python3 tests/studio.py "/Applications/RobloxStudio.app/Contents/MacOS/RobloxStudio"
```

The export came from Tripo Studio MCP in Codex. The ChatGPT prompt is a suggested workflow. The images are Blender renders of the real mesh on simple stand-ins. These tests do not certify the Studio importer, live avatar motion, equip behavior or marketplace eligibility. No user project was published.

## Measure the actual GLB

[Dimensions and estimates](geometry.json) come directly from the [mesh measurement](../tests/measure.py). To repeat them in a disposable Python environment, run the following commands. Inspect your own centered, trusted GLB by appending its path to the second command.

```sh
python -m pip install numpy trimesh
python tests/measure.py
```

The sample has one mesh, centered bounds and Y up. Recheck orientation and scale in Studio. Use the estimates as a starting point and fit the actual avatar visually.
