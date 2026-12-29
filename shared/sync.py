#!/usr/bin/env python3
"""Copies the files every just plug-in shares from shared/ into each submodule, with the product's name.

In shared/ the product is written justX / JUSTX / justx; each copy gets justComp / JUSTCOMP / justcomp etc.

    python3 shared/sync.py           write the copies
    python3 shared/sync.py --check   exit 1 if any copy differs (CI, or before committing)
"""
import argparse
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SHARED = ROOT / "shared"
ALL = ["justComp", "justEq", "justStem"]

# shared file -> plug-ins that use it unchanged
MANIFEST = {
    "src/core/DenseLayer.h": ["justComp", "justEq"],
    "src/core/AnalysisMath.h": ["justComp", "justEq"],
    "tools/AnalyzerChecks.h": ["justComp", "justEq"],
    "tools/WavReader.h": ["justComp", "justEq"],
    "tools/StateChecks.h": ["justComp", "justEq"],
    "cmake/SuitePlatform.cmake": ALL,
    "cmake/SuiteSetup.cmake": ALL,
    "cmake/SuitePackaging.cmake": ALL,
    "cmake/SuiteTargets.cmake": ALL,
    "cmake/SuiteCli.cmake": ALL,
    "cmake/SuiteCore.cmake": ["justComp", "justEq"],
    "tools/UiTest.h": ALL,
    "tools/EditorChecks.h": ["justComp", "justEq"],
    "src/plugin/ui/EditorHeader.h": ["justComp", "justEq"],
    "src/plugin/ui/EditorHeader.cpp": ["justComp", "justEq"],
    "src/plugin/ui/EditorLayout.h": ["justComp", "justEq"],
    "src/plugin/ui/LearnPanel.h": ["justComp", "justEq"],
    "src/plugin/ui/LearnPanel.cpp": ["justComp", "justEq"],
    "src/plugin/ui/PresetMenu.h": ["justComp", "justEq"],
    "src/core/Loudness.h": ["justComp", "justEq"],
    "src/core/FeatureAnalyzer.h": ["justComp", "justEq"],
    "src/core/FeatureAnalyzer.cpp": ["justComp", "justEq"],
    "src/plugin/MessageBridge.h": ALL,
    "src/plugin/PresetSelection.h": ["justComp", "justEq"],
    "src/plugin/StateParameters.h": ["justComp", "justEq"],
    ".gitignore": ["justComp", "justEq"],  # justStem's also ignores downloaded models and test audio
    ".editorconfig": ALL,
    ".clang-format": ALL,
    ".github/workflows/notify-justaudio.yml": ALL,
    "src/io/SupportPaths.h": ALL,
    "src/io/UpdateCheck.h": ALL,
    "src/io/UpdateCheck.cpp": ALL,
    "tools/Check.h": ALL,
    "src/core/SourceProfile.h": ["justComp", "justEq"],
    "src/plugin/ui/ThemeCore.h": ALL,
    "src/plugin/ui/ThemeCore.cpp": ALL,
    "src/plugin/ui/ThemeButtons.h": ALL,
    "src/plugin/ui/ThemeButtons.cpp": ALL,
    "src/plugin/ui/Gauge.h": ["justComp", "justStem"],
    "src/plugin/ui/Gauge.cpp": ["justComp", "justStem"],
    "src/plugin/ui/ParameterWidgets.h": ["justComp", "justEq"],
    "src/plugin/ui/ParameterWidgets.cpp": ["justComp", "justEq"],
    "tools/host_test.cpp": ALL,  # justEq adds tools/daw_test.cpp (latency, PDC, Linear Phase, shared spectra)
    ".github/workflows/build.yml": ["justComp", "justEq"],  # justStem's also builds models and the Standalone app
}


def render(text: str, product: str) -> str:
    return text.replace("justX", product).replace("JUSTX", product.upper()).replace("justx", product.lower())


def find_untracked_shared() -> list[str]:
    untracked = []
    for p in sorted(SHARED.rglob("*")):
        if not p.is_file():
            continue
        rel = p.relative_to(SHARED).as_posix()
        if rel == "sync.py" or p.name == ".DS_Store" or "__pycache__" in p.parts or rel.endswith(".pyc"):
            continue
        if rel not in MANIFEST:
            untracked.append(rel)
    return untracked


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync shared files into plugin submodules.")
    parser.add_argument("--check", action="store_true", help="Exit non-zero if any copy differs from shared/.")
    args = parser.parse_args()

    untracked = find_untracked_shared()
    if untracked:
        print("Untracked files in shared/ missing from MANIFEST:\n  " + "\n  ".join(untracked), file=sys.stderr)
        return 1

    drift = []
    for rel, products in MANIFEST.items():
        source = (SHARED / rel).read_text(encoding="utf-8")
        for product in products:
            target = ROOT / product / rel
            wanted = render(source, product)
            if target.exists() and target.read_text(encoding="utf-8") == wanted:
                continue
            if args.check:
                drift.append(f"{product}/{rel}")
            else:
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(wanted, encoding="utf-8", newline="\n")
                print(f"wrote {product}/{rel}")
    if drift:
        print("Out of sync with shared/ (run python3 shared/sync.py):\n  " + "\n  ".join(drift), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
