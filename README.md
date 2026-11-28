] # My DevOps Bootcamp Journey

  Name: [Your Full Name]
  Date Started: [Today's Date]

  ## Why I Joined This Bootcamp
  [2-3 sentences about your goals]

  ## What I Learned in Session 1
  - DevOps is a culture + practices + toolchain
  - CALMS framework: Culture, Automation, Lean, Measurement, Sharing
  - 8-stage lifecycle: Plan, Code, Build, Test, Release, Deploy, Operate, Monitor
  - Local environment is fully configured and ready

Tasks
1.  **File Management:** Practice creating (`touch`), copying (`cp`), moving/renaming (`mv`), and deleting (`rm`, `rm -i`, `rm -r`) files and directories. View and search contents using `cat`, `less`, `head`, `tail`, `find`, and `grep`.
2.  **Directory Navigation:** Navigate the file system using `pwd` and `cd` (absolute vs. relative paths). Create nested structures with `mkdir -p` and explore standard directories like `/etc`, `/var`, and `/tmp`.
3.  **System Monitoring and Administration:** Inspect system health using `ps aux`, `top`, `df -h`, `free -m`, and `uptime`. Manage users/groups and configure file permissions and ownership using `chmod`, `chown`, and `sudo`.
4.  **Networking Basics:** Verify connectivity and network configuration using `ping`, `ip addr`, and `netstat` or `ss`.
5.  **Pipes and Redirection:** Practice redirecting output (`>`, `>>`) and errors (`2>`). Chain commands together using pipes (`|`) to filter and process data (e.g., `grep`, `awk`, `sort`, `uniq`).
6.  **Shell Scripting:** Write a reusable Bash script that incorporates variables, conditionals, and loops to automate a directory creation and logging task. Ensure the script is executable.

Beginner DevOps Assessment - Linux and CLI Mastery
Overview
This repo shows my Linux and CLI skills for DevOps. I used Ubuntu terminal to complete all tasks: file creation, navigation, package management, permissions, process monitoring, redirection and filtering.
1. File System Navigation
Commands I used:
pwd
ls -la
mkdir linux-practice
cd linux-practice
cd ..
ls
What it does: pwd shows current directory. ls lists files. mkdir creates a directory. cd moves between directories.
2. File Creation
Commands I used:
echo "Hello, this is my Linux file creation task." > example.txt
cat > example2.txt
cat example.txt
cat example2.txt
What it does: echo with > creates a file. cat shows file content. I created example.txt and example2.txt inside linux-cli/file-creation/
Files created:
linux-cli/file-creation/example.txt
linux-cli/file-creation/example2.txt
3. File Manipulation
Commands I used:
cp example.txt example-copy.txt
mv example-copy.txt renamed.txt
rm renamed.txt
cat example.txt
ls -la
What it does: cp copies a file. mv moves or renames a file. rm deletes a file. cat reads a file.
4. Permissions
Commands I used:
ls -l example.txt
chmod 755 example.txt
chmod +x commands.sh
ls -l example.txt
What it does: ls -l shows permissions like rwx. chmod changes permissions. 755 means owner can read write execute, group and others can read execute.
5. Package Installation
Commands I used:
sudo apt update
sudo apt install -y tree curl htop
tree --version
curl --version
htop --version
What it does: apt update updates package list. apt install installs a package. I installed tree to show folder structure, curl to test internet, htop to monitor processes.
6. Process and System Monitoring
Commands I used:
ps aux
ps aux | head -20
top -n 1
htop
df -h
free -h
uptime
whoami
What it does: ps shows running processes. top and htop show live CPU and memory. df -h shows disk space. free -h shows memory usage. uptime shows how long system is running.
7. Redirection and Filtering
Commands I used:
echo "DevOps Linux Practice" > output.txt
cat output.txt >> output.txt
cat example.txt | grep DevOps
ls -la | sort
ps aux | grep bash
cat example.txt | wc -l
What it does: > writes output to a file. >> appends to a file. | sends output to next command. grep filters lines. sort sorts lines. wc -l counts lines.
How To Run
bash linux-cli/commands.sh
ls -la linux-cli/file-creation/
Conclusion
I completed all Linux tasks: navigation, file creation, file manipulation, permissions, package installation, process monitoring, redirection and filtering.
