# Directory Structure Convention

Every directory in my projects should contain at most **4 subdirectories and 4 files** (8 items total, split 4+4).

When creating a new file or directory would push a directory over this limit, don't just add it — reorganize first, in this priority order:

1. **Combine** — merge the new item's content into an existing file/directory if it's a natural fit.
2. **Nest** — place the new item inside an existing subdirectory if it logically belongs there.
3. **Group** — create a new subdirectory that groups 2 of the existing subdirectories (or files) together under a sensible name, freeing up a slot for the new item.

Apply this proactively whenever adding files/directories as part of a task — don't wait to be asked. If the right grouping isn't obvious, ask me rather than guessing at a name/structure.

# File Length Convention

Every code file should be at most **400 lines**. This doesn't apply to data/config/lock files (JSON, YAML, generated bindings, etc.) or Markdown (`.md`) files — only source code.

When an edit would push a code file over this limit, don't just add it — reorganize first, in this priority order:

1. **Extract functions** — pull cohesive chunks of logic already in the file into well-named helper functions, if that alone brings it under the limit.
2. **Split the file** — break it into multiple files/modules along its natural seams (one per responsibility), respecting the existing 4-file/4-directory cap per directory above.
3. **Group into a subdirectory** — if the split produces enough new files to need one, nest them under a new subdirectory named for the shared responsibility.

Apply this proactively whenever editing or creating code files as part of a task — don't wait to be asked. If the right split isn't obvious, ask me rather than guessing at a structure.
