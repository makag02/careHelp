
## USAGE run <python tools/localization_builder.py> from carehelp folder in terminal
import json
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[1]

ARB_FILE = PROJECT_ROOT / "lib" / "l10n" / "app_en.arb"
OUTPUT_FILE = PROJECT_ROOT / "lib" / "l10n" / "localization_lookup.dart"


def load_arb_keys():
    """Loads localization keys from app_en.arb.

    ARB metadata keys start with @ or @@, so those are skipped.
    Only real localization keys are returned.
    """
    if not ARB_FILE.exists():
        raise FileNotFoundError(f"Could not find ARB file: {ARB_FILE}")

    with ARB_FILE.open("r", encoding="utf-8") as file:
        arb_data = json.load(file)

    keys = []

    for key in arb_data.keys():
        if not key.startswith("@"):
            keys.append(key)

    keys.sort()
    return keys


def build_dart_file(keys):
    """Builds the Dart localization helper file text."""
    lines = [ "import 'app_localizations.dart';\n\n// helper is needed to lookup keys when key comes from models/datafiles\n// because data files store localization keys as plain strings, but flutter’s generated localization class uses direct getters, not dynamic lookup.\nString lookupLocalizedText(AppLocalizations l10n, String key) {", "  switch (key) {",
    ]

    for key in keys:
        lines.append(f"    case '{key}':")
        lines.append(f"      return l10n.{key};")

    lines.extend(
        [
            "    default:",
            "      return key;",
            "  }",
            "}",
            "",
        ]
    )

    return "\n".join(lines)


def main():
    keys = load_arb_keys()
    dart_text = build_dart_file(keys)

    OUTPUT_FILE.write_text(dart_text, encoding="utf-8")

    print(f"Generated: {OUTPUT_FILE}")
    print(f"Total keys added: {len(keys)}")


if __name__ == "__main__":
    main()