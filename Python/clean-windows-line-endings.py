#!/usr/bin/python3

import fileinput
import sys

from pathlib import Path

def poor_mans_arg():
    if len(sys.argv[1:]) >= 1:
        _target_file = Path(sys.argv[1])
    else:
        print("Expected file name (path) as sole argument")
        return

    if _target_file.exists() and _target_file.is_file():
        return _target_file
    else:
        print(f"File '{_target_file}' not found. quit")
        return

def blast_line_endings(target_file):
    with fileinput.input(files=target_file, inplace=True) as f:
        for line in f:
            print(line, end="")
    print("\nComplete!\n")
    return

def main():
    if (tfile := poor_mans_arg()):
        blast_line_endings(target_file=tfile)

if __name__ == "__main__":
    main()

