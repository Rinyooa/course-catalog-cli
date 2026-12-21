# Course Catalog Management CLI

A menu-driven, modular Bash CLI for managing department course records stored as `.crs` files inside `data/`. Built with Unix/Linux command-line utilities for fast, local record management and logging.

## Scripts
- `assign1.bash` — Interactive menu entry point (automatically creates `data/` if missing via `mkdir -p data`)
- `create.bash` — Create a new course record
- `read.bash` — Read and display an existing course record
- `update.bash` — Update details for an existing course
- `delete.bash` — Delete a course record
- `enroll.bash` — Adjust enrolled student counts
- `total.bash` — Show the total number of courses

## Features
- Modular 7-script architecture with interactive menu loop (`CTRL-D` to exit)
- Automatic `data/` directory initialization on startup for portability
- Supports full CRUD operations, enrollment deltas, and course totals
- Logs actions to `data/queries.log`

## Usage
Make the scripts executable and run the entry point:

```bash
chmod +x *.bash
./assign1.bash
