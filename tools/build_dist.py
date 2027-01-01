#!/usr/bin/env python3
"""
Backward-compatible entry point delegating to Sofwan.GG 2.0 tools/builder.py.
"""

from __future__ import annotations

import sys
from pathlib import Path

TOOLS_DIR = Path(__file__).resolve().parent
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from builder import (  # noqa: E402, F401
    compile_quick_list_to_luau,
    main,
    run_build,
    verify_zero_leak,
)

if __name__ == "__main__":
    main()
