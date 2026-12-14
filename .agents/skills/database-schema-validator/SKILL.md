---
name: database-schema-validator
description: Validates relational SQL database schema files against engineering best practices, primary key integrity, and naming conventions using an automated Python script. Trigger when reviewing, migrating, or creating database schema DDL files (*.sql).
---

# Database Schema Validator Skill (Level 4 - Custom Scripts)

This skill provides automated schema inspection, DDL validation, and security checking for SQL database migrations and definitions.

## Capabilities
1. **Structural Validation**: Ensures every table defines a clear and explicit `PRIMARY KEY`.
2. **Security & Accidental Loss Prevention**: Detects destructive DDL commands (`DROP DATABASE`, unrestricted drops) before execution.
3. **Encoding & Standards**: Recommends modern `utf8mb4` character set collation for complete internationalization.
4. **Automated Python Linter**: Runs a deterministic analysis script located in `scripts/validate_sql.py`.

## Folder Structure
```
database-schema-validator/
├── SKILL.md                 # This definition file
├── scripts/
│   └── validate_sql.py      # Automated schema validation script
└── references/
    └── sql-rules.md         # Full enterprise SQL schema best practices and rules
```

## How to Run Validation

### Command Execution
To validate a schema file within any project, run:
```bash
python .agents/skills/database-schema-validator/scripts/validate_sql.py "<path-to-sql-file>"
```

For the Badminton Shop project:
```bash
python .agents/skills/database-schema-validator/scripts/validate_sql.py "Database/database.sql"
```

## Reference Documentation
For complete database standards, indexing guidelines, and naming conventions, refer to [`references/sql-rules.md`](references/sql-rules.md).

