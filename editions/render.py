"""Render a local Jinja template using Jinja2."""
from pathlib import Path
import sys
from jinja2 import Template

print(Template(Path(sys.argv[-1]).read_text(encoding="utf-8")).render())
