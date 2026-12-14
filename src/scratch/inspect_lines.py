# -*- coding: utf-8 -*-
with open("src/main/java/com/javaweb/connect/UpdateDBSchema.java", "r", encoding="utf-8") as f:
    lines = f.readlines()

for i in range(120, min(140, len(lines))):
    print(f"{i+1}: {repr(lines[i])}")

