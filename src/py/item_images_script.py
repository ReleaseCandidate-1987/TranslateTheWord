from pathlib import Path

from qml_utils import to_resolved_url, to_relative_path

project_dir = Path(__file__).resolve().parents[2]

item_images_dir = project_dir / "assets/images/items"
item_images_model = project_dir / "App/Core/DataObjects/ItemImages.qml"

def execute_item_images():
    item_images = list(item_images_dir.glob("*.png"))

    names = set()

    for item_image in item_images:
        names.add(item_image.stem.split("_")[0] + 's')

    out = """pragma Singleton
import QtQuick
    
QtObject {\n
"""
    arrays = ""
    for name in names:
        prop = f'\treadonly property var {name}: [\n'
        for item_image in item_images:
            if item_image.stem.split("_")[0] + "s" != name:
                continue
            prop += "\t\t" + to_resolved_url(item_images_dir, item_images_model, item_image.name) + ",\n"
        prop += "\t]\n"
        arrays += prop
    out += arrays
    out += "}"

    if item_images_model.read_text(encoding="utf-8") != out:
        item_images_model.write_text(out, encoding="utf-8")
        print(f"ItemImages aktualisiert: {item_images_model}")

