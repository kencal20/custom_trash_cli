# trash

**A safer alternative to `rm` for the terminal.**

`trash` moves files and folders to `~/.trash` instead of permanently deleting them.  
You can list, restore, or empty the trash later.

```text
████████╗██████╗  █████╗ ███████╗██╗  ██╗
╚══██╔══╝██╔══██╗██╔══██╗██╔════╝██║  ██║
   ██║   ██████╔╝███████║███████╗███████║
   ██║   ██╔══██╗██╔══██║╚════██║██╔══██║
   ██║   ██║  ██║██║  ██║███████║██║  ██║
   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
```

---

## Why?

The normal `rm` command deletes files permanently.  
One mistake and the file is gone.

`trash` gives you a second chance by moving items into a trash folder first.

---

## Features

- Move files and folders to `~/.trash` instead of deleting them
- Restore items back to the current directory
- List everything currently in the trash
- Empty the trash when you're sure
- Automatic rename if a file with the same name already exists in trash
- Simple CLI with subcommands

---

## Installation

### Option 1 — Run locally

```bash
chmod +x index.sh
./index.sh del some_file.txt
```

### Option 2 — Install globally (recommended)

Run the startup script:

```bash
bash trash_startup_script.sh
```

Or install manually:

```bash
chmod +x index.sh
sudo ln -sf "$(pwd)/index.sh" /usr/local/bin/trash
```

After that you can run `trash` from anywhere.

---

## Usage

```bash
trash del <file...>          # Move files/folders to trash
trash restore <file...>      # Restore from trash to current directory
trash list                   # Show trash contents
trash ls                     # Same as list
trash empty                  # Permanently delete everything in trash
```

### Examples

```bash
# Move files to trash
trash del notes.txt photo.jpg

# Move a folder
trash del old_project/

# See what's in the trash
trash list

# Restore a file into the current folder
trash restore notes.txt

# Empty the trash (permanent)
trash empty
```

---

## How it works

| Action    | What happens                                      |
|-----------|---------------------------------------------------|
| `del`     | Moves items to `~/.trash/`                        |
| `restore` | Moves items from `~/.trash/` to the current dir   |
| `list`    | Shows files currently in the trash                |
| `empty`   | Permanently deletes everything inside `~/.trash/` |

If a file with the same name already exists in the trash, a timestamp is added:

```text
notes.txt
notes.txt.2026-08-08_21-30-15
```

---

## Notes

- Trash location: `~/.trash`
- Restore currently brings files back to the **current working directory**
- `empty` is permanent — use carefully
- This tool does **not** replace system `rm`; it is a safer separate command

### Optional alias (interactive shells only)

Add this to your `~/.bashrc` if you want `rm` to use trash by default:

```bash
alias rm='trash del'
alias rrm='/bin/rm'    # real rm when you need it
```

---

## Project structure

```text
trash/
├── index.sh                 # Main command
├── trash_startup_script.sh  # Optional installer / welcome banner
└── README.md
```

---

## License

MIT
```
