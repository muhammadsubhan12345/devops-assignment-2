# DevOps Assignment 2

Name: Muhammad Subhan Mian
Roll number: 65668
GitHub repo: https://github.com/muhammadsubhan12345/devops-assignment-2
Partner: (partner's name)
My PR to partner: (link later)
Partner's PR to me: (link later)

## Part 1
Two problems and fixes. Use: (a) developers and operations are separate teams that blame each other (fix: shared ownership and collaboration, a DevOps culture), and (b) releases happen only every three months, so they are huge and risky (fix: automated CI/CD with small, frequent releases).
Eight stages in order, each with one free tool from your slides. Suggestions, but use the ones from your slides: Plan (GitHub Issues), Code (Git), Build (Docker), Test (a test framework from class), Release (GitHub Releases), Deploy (Docker/Ansible), Operate (Linux/systemd), Monitor (Prometheus/Grafana).
CALMS: one action for each. Culture (hold a blameless review after a failed demo), Automation (run tests automatically on every push), Lean (keep tasks small and limit work in progress), Measurement (track how often you merge and how often builds fail), Sharing (document steps in README and help teammates).
(a) Deployment frequency and lead time for changes measure speed. Change failure rate and time to restore service measure stability. (b) An automated test that fails a push = Feedback. A blameless review after an outage = Continual learning. Releasing small changes daily = Flow.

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

Commands:
```

```

Output:
```

```

## Part 5, Task 2

Commands:
```

```

Output:
```

```

## Part 5, Task 3

Commands:
```

```

Output:
```

```

## Part 6, Task 1

Commands:
```

```

Output:
```

```

## Part 6, Task 2

Commands:
```

```

Output:
```

```

## Part 6, Task 3

Commands:
```

```

Output:
```

```

## Part 6, Task 4

Commands:
```

```

Output:
```

```