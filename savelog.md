---
description: Save today's work log to memory (copy logs + write daily summary)
---
Save today's log to memory:
1. Run `savelog` in the project folder. It copies the logs and prints the summary file path.
   (Paths come from `SAVELOG_LOG_DIR` and `SAVELOG_MEM_DIR`; defaults are `./.remember` and `./memory`.)
2. Read today's log (`today-<date>.md`, and `now.md` if present) from the log folder, then write or update the printed summary file with two sections: DONE and OPEN.
3. If the memory folder has an index file (`MEMORY.md`), add one line linking the summary if it's missing.
4. Reply in 3 lines: what was saved, the file path, the number of open items.
