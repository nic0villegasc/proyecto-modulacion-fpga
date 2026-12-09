#!/usr/bin/env python3
"""Embed web/page.html into src/page_html.h as a C string (run after editing the page).

    python sw/app_component/web/make_page.py
"""
import os

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "page.html")
OUT = os.path.join(HERE, "..", "src", "page_html.h")

lines = open(SRC, encoding="utf-8").read().splitlines()
with open(OUT, "w", encoding="utf-8", newline="\n") as f:
    f.write("/* Generated from sw/app_component/web/page.html by web/make_page.py: do not edit. */\n")
    f.write("#ifndef PAGE_HTML_H\n#define PAGE_HTML_H\nstatic const char PAGE_HTML[] =\n")
    for ln in lines:
        esc = ln.replace("\\", "\\\\").replace('"', '\\"')
        f.write(f'"{esc}\\n"\n')
    f.write(";\n#endif\n")
print("wrote", os.path.normpath(OUT), sum(len(l) + 1 for l in lines), "bytes")
