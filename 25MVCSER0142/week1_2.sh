#!/usr/bin/env bash
mkdir -p ~/25MVCSER0142/week1_2 && cd ~/25MVCSER0142/week1_2
echo -e "Welcome to Linux\nOperating Systems Lab\nLearning Linux Commands" > file1.txt
echo -e "Mango\nApple\nOrange\nBanana\nApple" > fruits.txt
echo -e "Ravi CSE\nPriya AIML\nRahul CSE\nAnjali ECE\nKiran AIML" > students.txt
wc file1.txt
wc -l file1.txt
wc -w file1.txt
wc -c file1.txt
sort fruits.txt
sort -r fruits.txt
sort -u fruits.txt
grep "CSE" students.txt
grep -n "CSE" students.txt
grep -c "CSE" students.txt
grep -v "CSE" students.txt
find . -name "*.txt"
find . -type f
find . -type d
date > output.txt
whoami >> output.txt
pwd >> output.txt
cat output.txt
ls | wc -l
cat fruits.txt | sort
cat students.txt | grep "CSE"
grep "CSE" students.txt | wc -l
cat fruits.txt | sort -u | head -n 3
cat students.txt | grep "CSE" > cse_students.txt
cat cse_students.txt
cat students.txt | grep "AIML" >> cse_students.txt
cat cse_students.txt
