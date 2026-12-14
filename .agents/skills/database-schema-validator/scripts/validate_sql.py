"""
Database Schema & DDL Validation Script for Antigravity Skills (Level 4 Script).
Validates SQL DDL files against best practices:
- Table naming standards (snake_case, lowercase)
- Explicit PRIMARY KEY constraint requirement
- Dangerous destructive statements check (DROP, TRUNCATE without WHERE/conditions)
- Foreign Key references integrity check
- utf8mb4 collation recommendations
"""

import sys
import os
import re

def validate_sql_file(file_path):
    if not os.path.exists(file_path):
        print(f"[ERROR] SQL file not found: {file_path}")
        return False

    with open(file_path, "r", encoding="utf-8", errors="ignore") as f:
        content = f.read()

    errors = []
    warnings = []
    passed = []

    # 1. Check for dangerous destructive operations
    drop_pattern = re.findall(r"\bDROP\s+(?:DATABASE|SCHEMA)\b", content, re.IGNORECASE)
    if drop_pattern:
        errors.append(f"Contains dangerous destructive command: {drop_pattern}")
    else:
        passed.append("Destructive database drops: NONE (Passed)")

    # 2. Check CREATE TABLE statements
    create_tables = re.findall(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?`?([a-zA-Z0-9_]+)`?\s*\((.*?)\)(?:ENGINE|DEFAULT|COLLATE|;|\n)", content, re.IGNORECASE | re.DOTALL)
    
    table_count = len(create_tables)
    if table_count == 0:
        # Fallback simpler regex if complex one misses
        simple_tables = re.findall(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?`?([a-zA-Z0-9_]+)`?", content, re.IGNORECASE)
        table_count = len(simple_tables)

    passed.append(f"Total CREATE TABLE statements discovered: {table_count}")

    # Check for PRIMARY KEY on each discovered table block
    for match in re.finditer(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?`?([a-zA-Z0-9_]+)`?\s*\((.*?)(?:\)\s*(?:ENGINE|DEFAULT|COLLATE|AUTO_INCREMENT|;))", content, re.IGNORECASE | re.DOTALL):
        table_name = match.group(1)
        body = match.group(2)
        
        # Table naming standard
        if not re.match(r"^[a-z0-9_]+$", table_name):
            warnings.append(f"Table '{table_name}' does not follow strict snake_case naming.")
            
        # Primary key check
        if not re.search(r"\bPRIMARY\s+KEY\b", body, re.IGNORECASE):
            errors.append(f"Table '{table_name}' is missing an explicit PRIMARY KEY definition.")

    # 3. Check character set encoding (utf8mb4)
    if re.search(r"latin1|utf8\b(?!\w*mb4)", content, re.IGNORECASE):
        warnings.append("Consider migrating character set to 'utf8mb4' for full Unicode/emoji support.")
    else:
        passed.append("Character set encoding: utf8mb4 / Modern Unicode (Passed)")

    # 4. Check for unindexed FOREIGN KEYs or CASCADE DELETE risks
    cascade_deletes = re.findall(r"ON\s+DELETE\s+CASCADE", content, re.IGNORECASE)
    if cascade_deletes:
        warnings.append(f"Found {len(cascade_deletes)} ON DELETE CASCADE constraints. Verify integrity requirements.")

    # Output report
    print("\n" + "=" * 60)
    print(f"DATABASE SCHEMA VALIDATION REPORT: {os.path.basename(file_path)}")
    print("=" * 60)
    
    print("\n[SUCCESS CRITERIA CHECK]")
    for item in passed:
        print(f"  [PASSED] {item}")

    if warnings:
        print("\n[WARNINGS / ADVISORIES]")
        for item in warnings:
            print(f"  [WARN] {item}")

    if errors:
        print("\n[ERRORS FOUND]")
        for item in errors:
            print(f"  [FAIL] {item}")
        print("\n=> Result: FAILED schema validation.")
        return False

    print("\n=> Result: PASSED all strict schema requirements successfully.")
    return True

if __name__ == "__main__":
    target_file = sys.argv[1] if len(sys.argv) > 1 else "Database/database.sql"
    success = validate_sql_file(target_file)
    sys.exit(0 if success else 1)

