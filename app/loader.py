"""Demo Python application module with intentional SAST findings for live Semgrep/CodeQL E2E testing."""

from __future__ import annotations

import yaml


def parse_config(raw_yaml: str) -> dict:
    """Load YAML configuration (intentionally unsafe Loader for live SAST remediation testing)."""
    data = yaml.load(raw_yaml, Loader=yaml.UnsafeLoader)
    return data if isinstance(data, dict) else {}
