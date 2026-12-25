import json
import os
from pathlib import Path
import sys
import tempfile
import time

path = Path(__file__).with_name("t410-health.json")
if len(sys.argv) == 2 and sys.argv[1] == "write":
    data = json.load(sys.stdin)
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as output:
        json.dump(data, output)
    os.replace(output.name, path)
else:
    try:
        data = json.loads(path.read_text())
        if time.time() - data["sample_time"] > 900:
            data = {"status": "Stale"}
    except (OSError, ValueError, KeyError, TypeError):
        data = {"status": "Waiting for data"}
    print(json.dumps(data))
