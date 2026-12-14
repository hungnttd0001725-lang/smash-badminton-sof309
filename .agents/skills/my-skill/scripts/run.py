#!/usr/bin/env python3
"""
==============================================================================
Antigravity Skill Engine - Project Health & Verification Automation
Workspace: Badminton Shop (Multi-environment resolution)
Standard: Google Antigravity Skills (Codelab Official Specification)
==============================================================================
"""

import os
import sys
from pathlib import Path

def resolve_workspace_root() -> Path:
    # 1. Tham số dòng lệnh chỉ định đường dẫn dự án
    if len(sys.argv) > 1 and sys.argv[1].strip():
        arg_path = Path(sys.argv[1].strip()).resolve()
        if arg_path.exists():
            return arg_path

    # 2. Thư mục làm việc hiện tại (Current Working Directory)
    cwd = Path.cwd().resolve()
    if (cwd / "pom.xml").exists() or (cwd / "src" / "main").exists():
        return cwd

    # 3. Phân giải tương đối nếu script nằm trong <Project>/.agents/skills/...
    try:
        relative_parent = Path(__file__).resolve().parents[4]
        if (relative_parent / "pom.xml").exists() or (relative_parent / "src" / "main").exists():
            return relative_parent
    except IndexError:
        pass

    # 4. Dự án mặc định Badminton Shop trên hệ điều hành
    default_workspace = Path(r"d:\website badminton")
    if default_workspace.exists():
        return default_workspace

    return cwd

WORKSPACE_ROOT = resolve_workspace_root()

CORE_DIRECTORIES = [
    WORKSPACE_ROOT / "src" / "main" / "java" / "com" / "javaweb",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "client",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "admin",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "layout",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "js",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "assets" / "js",
    WORKSPACE_ROOT / "tests"
]

ESSENTIAL_FILES = [
    WORKSPACE_ROOT / "pom.xml",
    WORKSPACE_ROOT / "Database" / "database.sql",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "layout" / "header_v1.jsp",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "layout" / "header_v2.jsp",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "layout" / "footer_v1.jsp",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "views" / "layout" / "footer_v2.jsp",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "assets" / "js" / "cart-manager.js",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "assets" / "js" / "app-error.js",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "js" / "models.js",
    WORKSPACE_ROOT / "src" / "main" / "webapp" / "js" / "validator.js"
]

def check_system_integrity():
    print("=================================================================")
    print(" [Antigravity Skill] Kiem tra toan ven he thong Badminton Shop")
    print(f" Muc tieu kiem tra: {WORKSPACE_ROOT}")
    print("=================================================================")
    
    missing_dirs = []
    for d in CORE_DIRECTORIES:
        if not d.exists():
            missing_dirs.append(str(d))
            print(f" [FAIL] Thieu thu muc: {d}")
        else:
            print(f" [PASS] Thu muc hop le: {d.name}/")

    missing_files = []
    for f in ESSENTIAL_FILES:
        if not f.exists() or f.stat().st_size == 0:
            missing_files.append(str(f))
            print(f" [FAIL] Thieu hoac rong: {f.name}")
        else:
            print(f" [PASS] Tep tin ton tai: {f.name} ({f.stat().st_size:,} bytes)")

    # Tổng hợp kết quả
    total_checks = len(CORE_DIRECTORIES) + len(ESSENTIAL_FILES)
    passed_checks = total_checks - len(missing_dirs) - len(missing_files)
    score_pct = (passed_checks / total_checks) * 100

    print("-----------------------------------------------------------------")
    print(f" Ket qua: {passed_checks}/{total_checks} muc dat chuan ({score_pct:.1f}%)")
    
    if missing_dirs or missing_files:
        print(" [WARNING] Can bo sung cac tep/thu muc con thieu!")
        return 1
    
    print(" [SUCCESS] He thong dat chuan 100% Antigravity Pro & Google Codelab!")
    return 0

if __name__ == "__main__":
    sys.exit(check_system_integrity())
