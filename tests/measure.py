"""Measure one centered GLB without changing it. Requires trimesh and numpy."""
from pathlib import Path
import argparse
import json
import numpy as np
import trimesh

parser = argparse.ArgumentParser()
parser.add_argument("file", type=Path, nargs="?", default=Path(__file__).resolve().parents[1] / "examples" / "TrailHat.glb")
file = parser.parse_args().file
if file.suffix.lower() != ".glb":
    raise SystemExit("Use a standalone, trusted GLB")
model = trimesh.load(file, file_type="glb", force="mesh", process=False, skip_materials=True, allow_remote=False)
dims = model.extents
if not np.all(np.isfinite(model.vertices)) or np.min(dims) < 1e-6:
    raise SystemExit("Expected a solid-scale model with finite coordinates")
center = model.bounds.mean(axis=0)
result = {"triangles": len(model.faces), "xyz": dims.tolist(), "bounds_center": center.tolist()}

# Meter-to-stud conversion is deliberately left to the Studio importer.
head_width = 2.0
head_height = 1.0
target_width = 1.45 * head_width
fitted_height = target_width * dims[1] / dims[0]
result["fitted_height_studs"] = float(fitted_height)
result["lowest_point_above_chin_studs"] = float(head_height - .36 * fitted_height)
result["assumptions"] = "Head is 2x1x1, slot at the top, hat is centered, seat 0.36."
print(json.dumps(result, indent=2))
