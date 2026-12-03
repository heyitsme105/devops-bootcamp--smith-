# DevOps Bootcamp - Practical Notes

## Task 1: File and Directory Management

### Objective
Practice creating, copying, renaming, moving, viewing, and deleting files and directories using the command line.

### Commands Executed

| Command | Purpose |
|---|---|
| `touch original.txt` | Creates an empty file. |
| `echo "My first DevOps file management exercise." > original.txt` | Writes text into the file. |
| `cp original.txt copy.txt` | Creates a copy of the original file. |
| `mv copy.txt renamed.txt` | Renames the copied file. |
| `mkdir archive` | Creates a directory named archive. |
| `mv renamed.txt archive/` | Moves the renamed file into archive. |
| `cat original.txt` | Displays the original file's contents. |
| `cat archive/renamed.txt` | Displays the moved file's contents. |
| `ls -lR` | Lists files and directories recursively, including permissions and ownership. |
| `rm -i original.txt` | Interactively asks for confirmation before deleting the original file. |

### Results and Observations

The exercise successfully created a text file, copied it, renamed the copy, and moved it into the archive directory.

The `ls -lR` command showed that `renamed.txt` was stored inside the archive directory. After running `rm -i original.txt` and confirming with `y`, the original file was removed while the archived copy remained.

The final directory listing confirmed that the archive directory and renamed file still existed.

### What I Learned

- How to create files and directories.
- How to copy and rename files.
- How to move files between directories.
- How to inspect directory contents recursively.
- How to delete files with interactive confirmation.
- How to read basic file permissions and ownership information.

### Evidence

Screenshot: `screenshots/01-file-management.png`

### Environment Note

These exercises were performed in the native macOS Terminal using the Z shell (zsh). The commands demonstrated here are also commonly used in Linux administration.


---

## Task 2: Directory Navigation

### Objective
Practice navigating the filesystem using absolute paths, relative paths, and directory inspection commands.

### Commands Executed

| Command | Purpose |
|---|---|
| `pwd` | Displays the current working directory. |
| `cd /Users/user/devops-bootcamp--smith-/artifacts` | Navigates using an absolute path. |
| `cd task2` | Navigates using a relative path. |
| `cd ..` | Moves one directory level up. |
| `cd -` | Returns to the previous working directory. |
| `cd ~/devops-bootcamp--smith-` | Navigates to the project root using the home directory shortcut. |
| `ls` | Lists files and directories in the current location. |
| `find . -name "notes.md"` | Searches for a file named notes.md. |
| `find . -type d` | Lists directories recursively. |

### Results and Observations

Successfully navigated between the project root, artifacts directory, and task2 directory using absolute and relative paths.

The `pwd` command confirmed the current working directory. The `ls` command displayed the project contents. The `find` command located `docs/notes.md` and listed directories throughout the project, including Git's internal directories.

### What I Learned

- How to identify my current working directory.
- The difference between absolute and relative paths.
- How to navigate using cd, cd .., and cd -.
- How to use the home directory shortcut (~).
- How to list files and search for files and directories.

### Evidence

Screenshot: `screenshots/02-directory-navigation.png`

### Environment Note

These exercises were performed using macOS Terminal and zsh.
