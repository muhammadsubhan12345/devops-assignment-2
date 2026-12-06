# DevOps Assignment 2

Name: Muhammad Subhan Mian
Roll number: 65668
GitHub repo: https://github.com/muhammadsubhan12345/devops-assignment-2
Partner: (partner's name)
My PR to partner: (link later)
Partner's PR to me: (link later)

## Part 1
1. Problems in the current setup
There are two main problems:

Slow release process: Developers complete features every two weeks, but operations deploys only once every three months. This creates delays and makes it difficult to deliver new features quickly. DevOps solves this through Continuous Integration and Continuous Delivery (CI/CD), allowing smaller and more frequent releases.
Blaming and poor communication: Developers and operations blame each other when a release fails. This creates conflict instead of solving problems. DevOps encourages collaboration, shared responsibility, and a blameless culture so both teams work together to prevent and fix issues.

2. Eight stages of the DevOps lifecycle
Plan – Jira (planning and tracking tasks).
Code – Git (version control).
Build – Maven (building applications).
Test – Selenium (automated testing).
Release – GitHub Releases (managing releases).
Deploy – Docker (deploying applications in containers).
Operate – Kubernetes (managing applications).
Monitor – Prometheus (monitoring application performance).

3. Five CALMS pillars
Culture: Team members communicate regularly and help each other instead of blaming one another.
Automation: Use automated tests and CI/CD pipelines to reduce manual work.
Lean: Break large tasks into smaller tasks and deliver them regularly.
Measurement: Track build success, deployment frequency, and application performance.
Sharing: Share knowledge, code, and documentation with all team members.

4. DORA metrics and Three Ways
(a) Four DORA metrics
Speed metrics:

Deployment Frequency – How often the team releases changes.
Lead Time for Changes – How long it takes for a code change to reach production.
Stability metrics:

Change Failure Rate – The percentage of deployments that cause problems.
Time to Restore Service – How long it takes to recover after a failure.
(b) Three Ways
Flow: Releasing small changes every day instead of one large release every three months.
Feedback: An automated test that fails a push within minutes.
Continual Learning: Conducting a blameless review after an outage to learn from mistakes and prevent them in the future.

## Part 2, Task 1

Commands:
```
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```
/home/subhan/assignment/linux:
data

/home/subhan/assignment/linux/data:
archive  reports

/home/subhan/assignment/linux/data/archive:

/home/subhan/assignment/linux/data/reports:
```

Explanation:
The -p option creates the parent folders automatically if they don't exist, so I could build the whole structure with one command.

## Part 2, Task 2

Commands:
```
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

Output:
```
total 4
drwxr-xr-x 4 subhan subhan 4096 Dec  7 01:10 data
-rw-r----- 1 subhan subhan    0 Dec  7 01:13 report.txt
-rwxr-xr-- 1 subhan subhan    0 Dec  7 01:13 run.sh

```

![Part 2 Task 2](screenshots/p2t2.png)

Explanation:
I used 640 for report.txt: the owner can read and write, the group can only read, and others have no access. I used 754 for run.sh: the owner can read, write and execute, the group can read and execute, and others can only read.

## Part 2, Task 3
Commands:
```
clear
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
```
Output:
```
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```
## Part 2, Task 4
Commands: 
```
clear
sleep 600 &
ps aux | grep "sleep 600"

kill YOUR_PID
sleep 600 &
ps aux | grep "sleep 600"
kill -9 YOUR_NEW_PID
```

Output:
```
[1] 3277
subhan      3277  0.0  0.2  16112  7964 pts/0    S    01:41   0:00 sleep 600
subhan      3284  0.0  0.0   4260  2452 pts/0    S+   01:41   0:00 grep --color=auto sleep 600
subhan@ACC-AHMED-MI:~/assignment/linux$ kill 600
sleep 600 &
ps aux | grep "sleep 600"
kill -9 561
-bash: kill: (600) - No such process
[2] 3313
subhan      3277  0.0  0.2  16112  7964 pts/0    S    01:41   0:00 sleep 600
subhan      3313  0.0  0.1  16112  7788 pts/0    S    01:42   0:00 sleep 600
subhan      3320  0.0  0.0   4260  2460 pts/0    S+   01:42   0:00 grep --color=auto sleep 600
-bash: kill: (561) - No such process
subhan@ACC-AHMED-MI:~/assignment/linux$

```

![Part 2 Task 4](screenshots/p2t4.png)

## Part 2, Task 5
Commands:
```
clear
whoami
groups
sudo apt update

cd ~/devops-assignment-1
git add .
git commit -m "Part 2: Linux command line answers and screenshots"
```

Output:
```
subhan
subhan adm cdrom sudo dip plugdev users
[sudo: authenticate] Password:
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:2 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:3 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Hit:4 http://security.ubuntu.com/ubuntu resolute-security InRelease
174 packages can be upgraded. Run 'apt list --upgradable' to see them.
subhan@ACC-AHMED-MI:~/assignment/linux$ cd ~/devops-assignment-1
git add .
git commit -m "Part 2: Linux command line answers and screenshots"
[main 01cde69] Part 2: Linux command line answers and screenshots
 2 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 screenshots/p2t4.png
```

## Part 3, Task 1

Commands:
```
mkdir ~/devops-assignment-1 && cd ~/devops-assignment-1
git init -b main
git config user.name "Muhammad Subhan Mian"
git config user.email "your-email"
git config user.name
git config user.email
```

Output:
```
subhan@ACC-AHMED-MI:~/devops-assignment-1$ git config user.email
muhammadsubhan5611@gmail.com
subhan@ACC-AHMED-MI:~/devops-assignment-1$ git config user.name
Muhammad Subhan Mian
subhan@ACC-AHMED-MI:~/devops-assignment-1$
```

Explanation:

## Part 3, Task 2

Commands:
```
mkdir scripts screenshots tmp
touch README.md answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
touch server.log .env
echo "test" > tmp/test.txt
git status
git add .
git commit -m "Initial commit: add README, answers.md and .gitignore"
```

Output:
```

```

Explanation:
(server.log, tmp/ and .env are ignored by .gitignore, so they don't appear in git status. Say .env often holds secrets, and logs and temp files are noise.)

## Part 3, Task 3

Commands:
```
clear
cd ~/devops-assignment-1
echo "This repository contains my DevOps Assignment 1." >> README.md
git status
git add README.md
git status
git commit -m "Update README with assignment description"


```

Output:
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   README.md
        modified:   answers.md

no changes added to commit (use "git add" and/or "git commit -a")
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   README.md

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   answers.md

[main 20e4e9b] Update README with assignment description
 1 file changed, 1 insertion(+)
```

## Part 3, Task 4

Commands:
```
clear
git remote add origin git@github.com:muhammadsubhan12345/devops-assignment-2.git
git push -u origin main
git remote -v
git log --oneline

```

Output:
```
[1]-  Done                       sleep 600  (wd: ~/assignment/linux)
(wd now: ~/devops-assignment-1)
[2]+  Done                       sleep 600  (wd: ~/assignment/linux)
(wd now: ~/devops-assignment-1)
Enumerating objects: 20, done.
Counting objects: 100% (20/20), done.
Delta compression using up to 4 threads
Compressing objects: 100% (16/16), done.
Writing objects: 100% (20/20), 77.39 KiB | 15.48 MiB/s, done.
Total 20 (delta 5), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (5/5), done.
To github.com:muhammadsubhan12345/devops-assignment-2.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
origin  git@github.com:muhammadsubhan12345/devops-assignment-2.git (fetch)
origin  git@github.com:muhammadsubhan12345/devops-assignment-2.git (push)
20e4e9b (HEAD -> main, origin/main) Update README with assignment description
01cde69 Part 2: Linux command line answers and screenshots
c20ea4c Fix answers.md header and Part 1, Part 3 notes
f272cd3 Add answers.md skeleton and Part 3 tasks 1-2 notes
73a0301 Initial commit: add README, answers.md and .gitignore
```

## Part 4, Task 1

Commands:
```
clear
git switch -c add-notes
echo "# Notes" > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "Branches keep new work separate from main." >> notes.md
git commit -am "Update notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
```
Switched to a new branch 'add-notes'
[add-notes e6294d6] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
[add-notes d7f5c9a] Update notes.md
 1 file changed, 1 insertion(+)
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
Updating 92fcf70..d7f5c9a
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
Deleted branch add-notes (was d7f5c9a).
* d7f5c9a (HEAD -> main) Update notes.md
* e6294d6 Add notes.md
* 92fcf70 (origin/main) Part 3: Git and GitHub answers
* 20e4e9b Update README with assignment description
* 01cde69 Part 2: Linux command line answers and screenshots
* c20ea4c Fix answers.md header and Part 1, Part 3 notes
* f272cd3 Add answers.md skeleton and Part 3 tasks 1-2 notes
* 73a0301 Initial commit: add README, answers.md and .gitignore
```

## Part 4, Task 2

Commands:
```
clear
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Change greeting to A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Change greeting to B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt

git add greeting.txt
git commit -m "Resolve merge conflict: keep both greetings"
cat greeting.txt
git push
```

Output:
```
[main 066dd72] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
Switched to a new branch 'branch-a'
[branch-a ddb65e7] Change greeting to A
 2 files changed, 34 insertions(+), 3 deletions(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
Switched to a new branch 'branch-b'
[branch-b dacb8d6] Change greeting to B
 1 file changed, 1 insertion(+), 1 deletion(-)
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
Updating 066dd72..ddb65e7
Fast-forward
 answers.md   | 35 +++++++++++++++++++++++++++++++++--
 greeting.txt |  2 +-
 2 files changed, 34 insertions(+), 3 deletions(-)
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b

subhan@ACC-AHMED-MI:~/devops-assignment-1$ git add greeting.txt
git commit -m "Resolve merge conflict: keep both greetings"
cat greeting.txt
git push
[main 8823c70] Resolve merge conflict: keep both greetings
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
Enumerating objects: 21, done.
Counting objects: 100% (21/21), done.
Delta compression using up to 4 threads
Compressing objects: 100% (15/15), done.
Writing objects: 100% (19/19), 2.10 KiB | 716.00 KiB/s, done.
Total 19 (delta 7), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (7/7), completed with 1 local object.
To github.com:muhammadsubhan12345/devops-assignment-2.git
   92fcf70..8823c70  main -> main
```

## Part 4, Task 3

Partner task (Didn't complete)

## Part 4, Task 4
Commands:
```
cd ~/devops-assignment-1
echo "Part 6 covers bash scripts and cron." >> README.md
git commit -am "Add Part 6 notes. Closes #1"
git push
```

Output:
```
subhan@ACC-AHMED-MI:~/devops-assignment-1$ cd ~/devops-assignment-1
echo "Part 6 covers bash scripts and cron." >> README.md
git commit -am "Add Part 6 notes. Closes #1"
git push
[main 4350b60] Add Part 6 notes. Closes #1
 2 files changed, 69 insertions(+), 10 deletions(-)
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Delta compression using up to 4 threads
Compressing objects: 100% (4/4), done.
Writing objects: 100% (4/4), 1.16 KiB | 591.00 KiB/s, done.
Total 4 (delta 2), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (2/2), completed with 2 local objects.
To github.com:muhammadsubhan12345/devops-assignment-2.git
   8823c70..4350b60  main -> main
```

## Part 5, Task 1

Commands (1a):
```
clear
sudo apt install -y apache2
systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl status apache2 --no-pager
systemctl is-active apache2
```

Commands (1b):
```
clear
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager
```

Output 1(a):
```
[sudo: authenticate] Password:
apache2 is already the newest version (2.4.66-2ubuntu2.9).
Summary:
  Upgrading: 0, Installing: 0, Removing: 0, Not Upgrading: 174
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Mon 2026-12-07 00:34:48 PKT; 1h 30min ago
 Invocation: c707131950bf4364952c59722483d8e2
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 1667 (apache2)
     Status: "Total requests: 0; Idle/Busy workers 100/0;Requests/sec: 0; Bytes served/sec:   0 B/sec"
      Tasks: 55 (limit: 4558)
     Memory: 5.5M (peak: 6.1M)
        CPU: 648ms
     CGroup: /system.slice/apache2.service
             ├─1667 /usr/sbin/apache2 -k start -DFOREGROUND
             ├─1683 /usr/sbin/apache2 -k start -DFOREGROUND
             └─1684 /usr/sbin/apache2 -k start -DFOREGROUND

Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Started apache2.service - The Apache HTTP Server.
○ apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: inactive (dead) since Mon 2026-12-07 02:04:58 PKT; 33ms ago
   Duration: 1h 30min 9.547s
 Invocation: c707131950bf4364952c59722483d8e2
       Docs: https://httpd.apache.org/docs/2.4/
    Process: 1667 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
    Process: 4296 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
   Main PID: 1667 (code=exited, status=0/SUCCESS)
     Status: "Total requests: 0; Idle/Busy workers 100/0;Requests/sec: 0; Bytes served/sec:   0 B/sec"
   Mem peak: 10.2M
        CPU: 792ms

Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 07 02:04:57 ACC-AHMED-MI systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 07 02:04:58 ACC-AHMED-MI systemd[1]: apache2.service: Deactivated successfully.
Dec 07 02:04:58 ACC-AHMED-MI systemd[1]: Stopped apache2.service - The Apache HTTP Server.
inactive
```

![Part 5 Task 1a](screenshots/p5t1a.png)

Output 1(b):
```
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
enabled
Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 00:34:48 ACC-AHMED-MI systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 07 02:04:57 ACC-AHMED-MI systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 07 02:04:58 ACC-AHMED-MI systemd[1]: apache2.service: Deactivated successfully.
Dec 07 02:04:58 ACC-AHMED-MI systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 07 02:08:15 ACC-AHMED-MI systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 02:08:15 ACC-AHMED-MI systemd[1]: Started apache2.service - The Apache HTTP Server.
```
![Part 5 Task 1b](screenshots/p5t1b.png)

## Part 5, Task 2

Commands:
```
clear
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

Output:
```
staging
staging
subhan@ACC-AHMED-MI:~/devops-assignment-1$
```
![Part 5 Task 2](screenshots/p5t2a.png)


## Part 5, Task 3

Commands:
```
clear
sudo systemctl enable --now ssh
hostname -I
ssh-keygen -t ed25519 -f ~/.ssh/id_lab
ssh-copy-id -i ~/.ssh/id_lab.pub subhan@localhost
ssh -i ~/.ssh/id_lab subhan@localhost

echo "hello" > ~/assignment/hello-from-subhan.txt
scp -i ~/.ssh/id_lab ~/assignment/hello-from-subhan.txt subhan@localhost:~
ls ~/hello-from-subhan.txt
cat ~/.ssh/authorized_keys
```

Output:
```
Synchronizing state of ssh.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable ssh
Created symlink '/etc/systemd/system/sshd.service' → '/usr/lib/systemd/system/ssh.service'.
Created symlink '/etc/systemd/system/multi-user.target.wants/ssh.service' → '/usr/lib/systemd/system/ssh.service'.
172.19.67.212
Generating public/private ed25519 key pair.
Enter passphrase for "/home/subhan/.ssh/id_lab" (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /home/subhan/.ssh/id_lab
Your public key has been saved in /home/subhan/.ssh/id_lab.pub
The key fingerprint is:
SHA256:b5VL8mtZOHBx1ez2jWMnYO2yDF5xPQJ1wQntPotljfc subhan@ACC-AHMED-MI
The key's randomart image is:
+--[ED25519 256]--+
|            .o+==|
|           .. o+o|
|            .+.o |
|          . =ooo+|
|        S .++*o+=|
|         ..==.O=*|
|         .o+oB+=+|
|         .. =o .E|
|           ..    |
+----[SHA256]-----+
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/subhan/.ssh/id_lab.pub"
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is: SHA256:9chmmm1j7MMEEEggTJeTrf59JN2yUfigwiC37SFO9bw
This key is not known by any other names.


subhan@ACC-AHMED-MI:~$ echo "hello" > ~/assignment/hello-from-subhan.txt
scp -i ~/.ssh/id_lab ~/assignment/hello-from-subhan.txt subhan@localhost:~
ls ~/hello-from-subhan.txt
cat ~/.ssh/authorized_key
hello-from-subhan.txt                                                                                                     100%    6    16.1KB/s   00:00
/home/subhan/hello-from-subhan.txt
cat: /home/subhan/.ssh/authorized_key: No such file or directory
```
![Part 5 Task 3](screenshots/p5t3.png)


## Part 6, Task 1

Commands:
```
cd ~/devops-assignment-1
cat > scripts/sys_report.sh << 'EOF'
#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
EOF

cat > scripts/backup_linux.sh << 'EOF'
#!/bin/bash
SRC="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
STAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SRC" ]; then
    echo "Error: source folder $SRC does not exist" >&2
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$DEST/linux-$STAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $DEST/linux-$STAMP.tar.gz"
EOF

cat > scripts/site_check.sh << 'EOF'
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$CODE" = "200" ]; then
    echo "OK"
else
    echo "FAIL $CODE"
    exit 1
fi
EOF
chmod +x scripts/*.sh
ls -l scripts
```

Command 2:
```
clear
cat scripts/sys_report.sh
./scripts/sys_report.sh
```

Output for command 1:
```
total 12
-rwxrwxr-x 1 subhan subhan 330 Dec  7 02:23 backup_linux.sh
-rwxrwxr-x 1 subhan subhan 160 Dec  7 02:23 site_check.sh
-rwxrwxr-x 1 subhan subhan 151 Dec  7 02:23 sys_report.sh
```

Output for command 2:
```
#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
Hostname: ACC-AHMED-MI
Date: 2026-12-07
User: subhan
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.6G  955G   1% /
```

![Part 6 Task 1](screenshots/p6t1.png)


## Part 6, Task 2

Commands:
```
clear
cat scripts/backup_linux.sh
./scripts/backup_linux.sh
echo $?
ls ~/assignment/backups
tar -tzf ~/assignment/backups/linux-*.tar.gz
mv ~/assignment/linux ~/assignment/linux_old
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_old ~/assignment/linux
```

Output:
```
#!/bin/bash
SRC="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
STAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SRC" ]; then
    echo "Error: source folder $SRC does not exist" >&2
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$DEST/linux-$STAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $DEST/linux-$STAMP.tar.gz"
Backup created: /home/subhan/assignment/backups/linux-2026-12-07-0230.tar.gz
0
linux-2026-12-07-0229.tar.gz  linux-2026-12-07-0230.tar.gz
```
![Part 6 Task 2](screenshots/p6t2.png)


## Part 6, Task 3

Commands:
```
clear
cat scripts/site_check.sh
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
```

Output:
```
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$CODE" = "200" ]; then
    echo "OK"
else
    echo "FAIL $CODE"
    exit 1
fi
[sudo: authenticate] Password:
OK
0
FAIL 000
1
```
![Part 6 Task 3](screenshots/p6t3.png)
