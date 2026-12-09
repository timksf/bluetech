#!/usr/bin/env python3
"""Expand BSC's Verilog inout port aliases for the Yosys Verilog frontend."""
import argparse
from pathlib import Path
import re


def prepare(source, destination):
    text = source.read_text()

    def expand(module):
        body = module.group(0)
        header = re.search(r'\bmodule\s+\w+\s*\((.*?)\);', body, re.S)
        if header is None:
            return body
        aliases = re.findall(r'\.([\w$]+)\s*\(\s*([\w$]+)\s*\)', header[1])
        if not aliases:
            return body
        names = dict((internal, external) for external, internal in aliases)
        if len(names) != len(aliases):
            raise ValueError(f'{source}: multiple external names for one inout')
        flat = re.sub(r'\.([\w$]+)\s*\(\s*([\w$]+)\s*\)', r'\1', header[1])
        body = body[:header.start(1)] + flat + body[header.end(1):]
        return re.sub(r'[A-Za-z_][\w$]*', lambda token: names.get(token[0], token[0]), body)

    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(re.sub(r'\bmodule\b.*?\bendmodule\b', expand, text, flags=re.S))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path)
    parser.add_argument('destination', type=Path)
    args = parser.parse_args()
    prepare(args.source, args.destination)
