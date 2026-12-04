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

## Task 4: Permissions and Ownership

### Objective
Practise inspecting and changing file permissions and identifying file ownership on macOS.

### Commands Practised

| Command | Purpose |
|---|---|
| `touch permissions-test.txt` | Create a test file |
| `ls -l` | Inspect permissions, owner and group |
| `chmod 600 permissions-test.txt` | Restrict access to the owner |
| `chmod u+x permissions-test.txt` | Add execute permission for the owner |
| `chmod 755 permissions-test.txt` | Set owner to full access and group/others to read and execute |
| `whoami` | Display the current username |
| `id` | Display user and group information |
| `stat -f` | Inspect detailed file metadata on macOS |

### Results

The initial file permissions were 644 (`-rw-r--r--`).

The permissions were changed to 600 (`-rw-------`), then owner execute permission was added, producing 700 (`-rwx------`).

Finally, the permissions were changed to 755 (`-rwxr-xr-x`).

The file owner was `user`, with the group `staff`. The account UID was 501 and the primary group ID was 20.

### Key Lessons

- File permissions control who can read, write or execute a file.
- `chmod` changes file permissions.
- `whoami` and `id` help identify the current user and groups.
- `ls -l` displays file ownership and permissions.
- macOS uses BSD-style `stat` options, which differ from common Linux examples.

### Evidence

Screenshot: `screenshots/04-permissions-ownership.png`

Task workspace: `artifacts/task4/`

### Environment

Performed using macOS 14.6.1, Terminal and zsh.

## Task 5: Redirection and Filtering

### Objective
Practise output redirection, input redirection, filtering, sorting and counting text using command-line tools.

### Commands Practised

| Command | Purpose |
|---|---|
| `>` | Redirect output into a file |
| `>>` | Append output to a file |
| `<` | Redirect file contents as input |
| `wc -l` | Count lines |
| `grep "apple"` | Filter lines containing apple |
| `grep -c "apple"` | Count matching lines |
| `sort` | Sort lines alphabetically |
| `uniq` | Remove adjacent duplicate lines |
| `uniq -c` | Count occurrences of unique lines |
| `\|` | Pass output between commands |

### Results

Created a sample file containing nine fruit entries.

- `wc -l` returned 9 lines.
- `grep "apple"` returned three matching lines.
- `grep -c "apple"` returned 3.
- `sort sample.txt | uniq | wc -l` returned 5 unique fruit names.
- `sort sample.txt | uniq -c` counted each fruit.
- Redirected the fruit counts into `fruit-counts.txt`.

### Fruit Count Results

| Fruit | Occurrences |
|---|---:|
| apple | 3 |
| banana | 2 |
| grape | 1 |
| mango | 1 |
| orange | 2 |

### Key Lessons

- Redirection saves command output or supplies file input.
- Pipes connect commands into useful workflows.
- `grep` searches for matching text.
- `sort` and `uniq` help organize and summarize data.
- `wc` provides useful line counts.

### Evidence

Screenshot: `screenshots/05-redirection-filtering.png`

Task workspace: `artifacts/task5/`

### Environment

Performed using macOS Terminal and zsh.

## Task 6: Process Monitoring

### Objective
Practise viewing, monitoring, identifying and managing running processes using macOS Terminal.

### Commands Practised

| Command | Purpose |
|---|---|
| `ps` | Display processes associated with the current Terminal session |
| `ps aux` | Display a broader list of running processes |
| `head -15` | Display the first 15 lines of output |
| `top -l 1` | Display a one-time process and system activity snapshot on macOS |
| `pgrep -fl Terminal` | Search for processes matching Terminal |
| `sleep 300 &` | Start a background test process |
| `jobs -l` | Display background jobs and their process IDs |
| `kill %1` | Send a termination signal to background job 1 |

### Practical Exercise

Inspected running processes using `ps` and `ps aux`.

Used `top -l 1` to obtain a snapshot of system and process activity.

Used `pgrep` to search for Terminal-related processes.

Started a background `sleep` process, inspected it with `jobs -l`, and sent it a termination signal using `kill %1`.

### Key Lessons

- Every running process has a process ID (PID).
- `ps` displays process information.
- `top` provides system activity information.
- Background jobs can be inspected using `jobs`.
- The `kill` command sends signals to processes.
- macOS uses BSD-specific options for some process-monitoring commands.

### Evidence

- `screenshots/06a-process-information.png`
- `screenshots/06b-process-control.png`

Task workspace: `artifacts/task6/`

### Environment

Performed using macOS Terminal and zsh.

## Task 7: Shell Scripting

### Objective
Practise creating, executing and managing Bash scripts using variables, user input, conditional statements, loops and exit codes.

### Scripts Created

| Script | Purpose |
|---|---|
| `system-info.sh` | Displays username, current directory, date and directory contents |
| `greeting.sh` | Accepts user input and displays a personalized greeting |
| `file-check.sh` | Checks whether a specified file exists |
| `loop.sh` | Uses a for loop to display numbers from 1 to 5 |
| `error-check.sh` | Checks for a required file and returns an exit status |

### Concepts Practised

- Bash script structure and the `#!/bin/bash` shebang.
- Making scripts executable with `chmod +x`.
- Variables and user input using `read`.
- Conditional statements using `if`, `else` and `fi`.
- File testing using `-f`.
- Loops using `for`, `do` and `done`.
- Exit codes using `exit` and `$?`.

### Results

Created and executed five Bash scripts successfully.

The system information script displayed system and directory information. The greeting script accepted user input. The file-checking script confirmed that the required file existed. The loop script displayed numbers from 1 to 5.

The error-checking script found the required file and returned exit code `0`, confirming successful execution.

### Key Lessons

- Shell scripts automate repeated command-line tasks.
- The shebang identifies the interpreter used to run a script.
- Variables store and reuse information.
- Conditional statements allow scripts to make decisions.
- Loops repeat commands.
- Exit codes communicate whether a script succeeded or failed.

### Evidence

- `screenshots/07a-script-files.png`
- `screenshots/07b-script-execution.png`

Task workspace: `artifacts/task7/`

### Environment

Performed using macOS Terminal and zsh, with scripts executed using Bash.
