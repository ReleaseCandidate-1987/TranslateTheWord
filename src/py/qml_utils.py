from os.path import relpath
from pathlib import Path

project_dir = Path(__file__).resolve().parents[2]

def to_relative_path(directory, item):
    return Path(relpath(directory, start=item.parent)).as_posix()

def to_list_element(name, orig):
    return f'\tListElement{{ difficulty: 2; word: "{name}"; source: "../../../assets/images/words/{orig}" }}\n'

def to_resolved_url(directory, item, name):
    return f'Qt.resolvedUrl("{to_relative_path(directory, item)}/{name}")'