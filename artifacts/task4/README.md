# Task 4: Permissions and Ownership

## Objective
Practise inspecting and modifying file permissions and understanding file ownership on macOS.

## Commands Practised

- `touch permissions-test.txt` - Create a test file.
- `ls -l` - Inspect file permissions, owner and group.
- `chmod 600` - Give the owner read and write permissions only.
- `chmod u+x` - Add execute permission for the owner.
- `chmod 755` - Give the owner full permissions and group/others read and execute permissions.
- `whoami` - Display the current username.
- `id` - Display user ID and group information.
- `stat -f` - Inspect detailed file metadata on macOS.

## Results
Successfully changed file permissions from 644 to 600, then added owner execute permission, and finally changed the permissions to 755.

The file owner was `user` and the group was `staff`.

## Evidence
See `screenshots/04-permissions-ownership.png`.

Detailed explanations are available in `docs/notes.md`.

## Environment
Performed using macOS Terminal and zsh.
