#!/usr/bin/env python3
"""Update Russian search terms in the bundled emoji catalog.

Pass common/annotations/ru.xml and common/annotationsDerived/ru.xml from
https://github.com/unicode-org/cldr/tree/release-49 to this script, in that order.
See shell/plugins/emojis/UNICODE-LICENSE for the terms covering the output.
"""

import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET


if len(sys.argv) != 3:
  sys.exit(f"Usage: {sys.argv[0]} ANNOTATIONS_XML DERIVED_ANNOTATIONS_XML")

catalog = Path(__file__).resolve().parents[1] / "shell/plugins/emojis/emojis.json"
entries = json.loads(catalog.read_text(encoding="utf-8"))
keywords = {}

for source in sys.argv[1:]:
  for annotation in ET.parse(source).findall("./annotations/annotation"):
    emoji = annotation.attrib["cp"].replace("\ufe0f", "")
    terms = keywords.setdefault(emoji, set())
    terms.update(term.strip() for term in (annotation.text or "").split("|") if term.strip())

if not keywords:
  sys.exit("Pass the Russian CLDR annotations and derived annotations XML files.")

for entry in entries:
  terms = keywords.get(entry["e"].replace("\ufe0f", ""))
  if terms:
    entry["ru"] = " | ".join(sorted(terms))
  else:
    entry.pop("ru", None)

catalog.write_text(json.dumps(entries, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")
