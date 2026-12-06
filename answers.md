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

## Part 3, Task 4

## Part 4, Task 1

## Part 4, Task 2

## Part 4, Task 3

## Part 4, Task 4

## Part 5, Task 1

## Part 5, Task 2

## Part 5, Task 3

## Part 6, Task 1

## Part 6, Task 2

## Part 6, Task 3

## Part 6, Task 4
