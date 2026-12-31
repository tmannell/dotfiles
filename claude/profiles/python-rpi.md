# Python on Raspberry Pi profile
For Python projects that run on a Raspberry Pi and talk to hardware
(GPIO, displays, USB/MIDI devices).

## Local environment
- Use a virtualenv in `.venv`, created with
  `python3 -m venv --system-site-packages .venv` so apt-installed
  hardware libraries (e.g. `python3-lgpio`) are visible. Run tools as
  `.venv/bin/<tool>`. Dependencies go in `pyproject.toml`.
- Never edit code in `.venv` or installed packages.

## Checks
- Python: `.venv/bin/ruff check <files>` (`D` docstring rules on, Google
  convention, set in `pyproject.toml`)
- Python: `.venv/bin/ruff format --check <files>`
- Python: `.venv/bin/mypy <files>`

## Testing
- pytest, tests in `tests/`, named `test_<module>.py`.
- Run: `.venv/bin/pytest <path>`; for the whole suite, `.venv/bin/pytest`.
- Coverage: `.venv/bin/pytest --cov=<package> --cov-report=term-missing <path>`
- Unit tests run on the dev machine while working; run the whole suite on
  the Pi once before handoff.
- Hardware (GPIO, displays, USB/MIDI devices) and timing (jitter): no
  automated tests; manual check steps on the Pi in the handoff.

## Conventions
- Write for the Python version on the Pi (set `requires-python` in
  `pyproject.toml`), even if the dev machine has a newer one.
- Keep code that talks to hardware in small modules, one per device. The
  rest of the code works with plain values, so it can be tested without
  the Pi.
- Services run under systemd and log to stdout/stderr (read with
  `journalctl`), not to log files.
- On SIGTERM (systemd stopping the service), release GPIO pins and close
  devices before exiting.
