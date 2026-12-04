# Task 6: Process Monitoring

## Objective
Practise viewing, monitoring, identifying and managing running processes using macOS Terminal.

## Commands Practised

- `ps` - Display processes associated with the current Terminal session.
- `ps aux` - Display a broader list of running processes.
- `head -15` - Display the first 15 lines of command output.
- `top -l 1` - Display a one-time system and process activity snapshot on macOS.
- `pgrep -fl` - Search for processes by command name.
- `sleep 300 &` - Start a background test process.
- `jobs -l` - Display background jobs and their process IDs.
- `kill %1` - Send a termination signal to background job 1.

## Results
Inspected running processes and system activity, searched for Terminal processes, started a background sleep process, identified it as a job and terminated it.

## Evidence
- screenshots/06a-process-information.png
- screenshots/06b-process-control.png

Detailed explanations are available in docs/notes.md.

## Environment
Performed using macOS Terminal and zsh.
