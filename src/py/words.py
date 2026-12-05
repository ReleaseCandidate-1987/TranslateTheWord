from pathlib import Path
from os.path import relpath
import re
import json
from time import sleep
# from qml_utils import project_dir, to_list_element, to_relative_path
from qml_utils import project_dir, to_relative_path

words_images_dir = project_dir / "assets/images/words"
translation_model = project_dir / "App/Core/Models/TranslationModel.qml"
words_json = Path("words.json")  # Wie bisher im aktuellen Arbeitsverzeichnis.


def execute_words_images():
    word_images = sorted(words_images_dir.glob("*.png"))

    # words = []
    # Vorhandene Einträge mit ihren manuell gepflegten Werten laden.
    json_exists = words_json.exists()
    words = json.loads(words_json.read_text(encoding="utf-8")) if json_exists else []
    existing_names = {entry["name"] for entry in words}
    words_changed = not json_exists

    for word in word_images:
        name = re.sub(r"[-x]?\d+", "", word.stem)

        # Bereits gespeicherte Einträge vollständig übernehmen.
        if name in existing_names:
            continue

        words.append({
            "difficulty": 1,
            "name": name,
            "source": to_relative_path(words_images_dir, translation_model) + "/" + word.name,
        })
        existing_names.add(name)
        words_changed = True

        # list_model += to_list_element(name, word.name)

    # with open("words.json", "w", encoding="utf-8") as f:
    #     json.dump(words, f, ensure_ascii=True, indent=4)
    if words_changed:
        with words_json.open("w", encoding="utf-8") as f:
            json.dump(words, f, ensure_ascii=True, indent=4)

    list_model = """import QtQuick
    /*
        sources:
        https://freeicon.com/free-icons/coconut/flat
    */
    ListModel {\n"""

    # Das Modell aus allen geladenen und neu ergänzten JSON-Einträgen erzeugen.
    for entry in words:
        name = json.dumps(entry["name"])
        source = json.dumps(entry["source"])
        list_model += (
            f'        ListElement {{ difficulty: {entry["difficulty"]}; '
            f'word: {name}; source: {source} }}\n'
        )

    list_model += "}"

    # if translation_model.read_text(encoding="utf-8") != list_model:
    if not translation_model.exists() or translation_model.read_text(encoding="utf-8") != list_model:
        translation_model.write_text(list_model, encoding="utf-8")
        print(f"Words aktualisiert: {translation_model}")


execute_words_images()