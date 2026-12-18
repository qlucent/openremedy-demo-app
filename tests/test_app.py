"""Unit tests verified by OpenRemedy and PR CI before/after remediation."""

from app.loader import parse_config


def test_parse_config_reads_valid_yaml() -> None:
    cfg = parse_config("service: demo\nport: 8080\n")
    assert cfg == {"service": "demo", "port": 8080}


def test_parse_config_handles_empty() -> None:
    assert parse_config("") == {}
