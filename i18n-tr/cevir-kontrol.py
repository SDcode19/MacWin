#!/usr/bin/env python3
from __future__ import annotations
"""
MacWin ortak Türkçe i18n yardımcısı.
Kullanım:
  python3 i18n-tr/cevir-kontrol.py <kaynak_en_strings_veya_app_yolu> [cikti_tr_Localizable.strings]

1) Bir .app verildiğinde tr.lproj durumunu kontrol eder.
2) Bir en.lproj/Localizable.strings dosyası verildiğinde sozluk-tr.json ile
   eşleşenleri otomatik Türkçeye çevirir, eksik kalanları TODO olarak raporlar.
"""
import json
import os
import re
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
DICT_PATH = os.path.join(SCRIPT_DIR, "sozluk-tr.json")


def load_dict():
    with open(DICT_PATH, encoding="utf-8") as f:
        data = json.load(f)
    terms = data.get("terms", {})
    lower_map = {k.lower(): v for k, v in terms.items()}
    return terms, lower_map


def check_app(app_path: str):
    res = os.path.join(app_path, "Contents", "Resources")
    tr = os.path.join(res, "tr.lproj")
    if os.path.isdir(tr):
        print(f"[VAR] {os.path.basename(app_path)} -> tr.lproj mevcut")
    else:
        lprojs = [d for d in sorted(os.listdir(res)) if d.endswith(".lproj")] if os.path.isdir(res) else []
        print(f"[YOK] {os.path.basename(app_path)} -> mevcut diller: {', '.join(lprojs) or 'yok'}")


def translate_strings(src_path: str, out_path: str | None):
    terms, lower_map = load_dict()
    with open(src_path, encoding="utf-8", errors="ignore") as f:
        lines = f.readlines()

    out_lines = []
    matched = 0
    missing = 0
    pat = re.compile(r'^(\s*"(?:[^"\\]|\\.)*"\s*=\s*")((?:[^"\\]|\\.)*)("\s*;.*)$')

    for line in lines:
        m = pat.match(line)
        if not m:
            out_lines.append(line)
            continue
        prefix, val, suffix = m.group(1), m.group(2), m.group(3)
        tr_val = terms.get(val) or lower_map.get(val.lower())
        if tr_val:
            out_lines.append(f"{prefix}{tr_val}{suffix}\n")
            matched += 1
        else:
            out_lines.append(f"{prefix}{val}{suffix} /* TODO-TR */\n")
            missing += 1

    print(f"Otomatik eşleşen: {matched} | Elle çevrilecek: {missing}")
    if out_path:
        os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
        with open(out_path, "w", encoding="utf-8") as f:
            f.writelines(out_lines)
        print(f"Yazıldı: {out_path}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    target = sys.argv[1]
    if target.endswith(".app"):
        check_app(target)
    else:
        translate_strings(target, sys.argv[2] if len(sys.argv) > 2 else None)
