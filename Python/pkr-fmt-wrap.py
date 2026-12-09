#!/usr/bin/env python3

import subprocess
from pathlib import Path
from shutil import which

def which_packer():
    return which("packer")

def kyrun(bn, flags: list = None, **kwargs):
    if isinstance(bn, str):
        cmd = [bn]
    elif isinstance(bn, list):
        cmd = bn
    else:
        raise SystemError("Error: invalid value for cmd")

    if flags:
        for f in flags:
            cmd.append(f)

    try:
        r = subprocess.run(cmd, timeout=15, stderr=subprocess.STDOUT, stdout=subprocess.PIPE)
    except TimeoutError:
        print(f"Error: time out encountered: '{cmd}'")
        return

    return r.stdout.decode("utf-8")

def find_hcls(d: str|Path = None) -> list[Path]:
    if not d:
        d = Path.cwd()
    else:
        d = Path(d)

    return [x for x in d.rglob("*.hcl")]

def main():
    if not (packer := which_packer()):
        raise SystemError("Packer not found in path.")

    hcls = find_hcls()
    if not hcls:
        print("No hcl files found; nothing to do")
        return

    for h in hcls:
        print(f"packer fmt {h}")
        kyrun(packer, flags=["fmt", h])


if __name__ == "__main__":
    main()

