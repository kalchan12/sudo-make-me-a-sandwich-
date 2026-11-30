import subprocess
import os

API_SCRIPT = ""


def setup(script_dir: str) -> None:
    global API_SCRIPT
    API_SCRIPT = os.path.join(script_dir, "core", "python_api.sh")


def _build_env() -> dict[str, str]:
    env = os.environ.copy()
    env["YES_MODE"] = os.environ.get("YES_MODE", "true")
    env["DRY_RUN"] = os.environ.get("DRY_RUN", "false")
    env["VERBOSE_MODE"] = os.environ.get("VERBOSE_MODE", "false")
    env["UNINSTALL_MODE"] = os.environ.get("UNINSTALL_MODE", "false")
    env["USER_MODE"] = os.environ.get("USER_MODE", "false")
    return env


def call(func: str, *args: str) -> tuple[int, str, str]:
    if not API_SCRIPT:
        raise RuntimeError(
            "bash.call() used before bash.setup() — "
            "call bash.setup(script_dir) first."
        )
    cmd = ["bash", API_SCRIPT, func] + list(args)
    result = subprocess.run(cmd, capture_output=True, text=True, timeout=600, env=_build_env())
    return result.returncode, result.stdout, result.stderr


def call_streaming(func: str, *args: str) -> int:
    """Invoke a bash catalog function with live terminal stdout/stderr streaming."""
    if not API_SCRIPT:
        raise RuntimeError(
            "bash.call_streaming() used before bash.setup() — "
            "call bash.setup(script_dir) first."
        )
    cmd = ["bash", API_SCRIPT, func] + list(args)
    result = subprocess.run(cmd, env=_build_env())
    return result.returncode


def run(cmd: str) -> tuple[int, str, str]:
    result = subprocess.run(cmd, capture_output=True, text=True, timeout=600, shell=True)
    return result.returncode, result.stdout, result.stderr
