# Lab 2: EC2 User Data Static Website Automation

## Workplace Scenario
As a junior systems administrator, I am responsible for quickly deploying and configuring servers for various departments. Manually setting up web servers every time a new instance is launched is time-consuming and error-prone. This lab demonstrates how to automate the entire process using **EC2 User Data** and a Bash startup script so that a fully functional static website is live immediately after the instance boots.

## What the Script Does
The `startup.sh` script runs automatically when the EC2 instance launches (via User Data). It:

- Updates the system and installs Apache (`httpd`)
- Starts and enables the web server
- Creates a professional, responsive static website
- Places the website in `/var/www/html/index.html`

The website includes:
- My name (Bilal)
- A background gradient and modern styling
- An embedded image
- Three distinct sections: **About Me**, **Project Description**, and **Contact**

Everything is fully automated — no SSH or manual configuration is required.

## Commands Used in `startup.sh`

| Command                  | Definition                                      | Why It Was Used |
|--------------------------|-------------------------------------------------|-----------------|
| `#!/bin/bash`            | Shebang – specifies the interpreter             | Tells the system to run the script with Bash |
| `echo`                   | Prints text to console or files                 | Logs progress and status messages |
| `sleep`                  | Pauses execution for a number of seconds        | Gives the instance time to fully boot before installing packages |
| `dnf update -y`          | Updates all installed packages                  | Ensures the latest security patches are applied |
| `dnf install -y httpd`   | Installs the Apache web server                  | Installs the web server automatically |
| `systemctl enable httpd` | Enables the service to start on boot            | Makes Apache start automatically after reboots |
| `systemctl start httpd`  | Starts the Apache service                       | Launches the web server immediately |
| `cat > file << 'HTML'`   | Heredoc – writes multi-line content to a file   | Creates the complete `index.html` page |
| `chmod -R 755`           | Changes file permissions                        | Makes the website files readable by Apache |
| `chown`                  | Changes file ownership                          | Ensures Apache has proper ownership of the files |

## How to Run the Project

1. Make sure all Terraform files and `startup.sh` are in the same folder.
2. Run:
   ```bash
   terraform init
   terraform apply -auto-approve