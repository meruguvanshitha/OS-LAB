#!/usr/bin/env bash
mkdir -p ~/25MVCSER0142/week1_1 && cd ~/25MVCSER0142/week1_1
pwd
ls -la
touch test.txt
echo "sample" > test.txt
cp test.txt test_copy.txt
mv test_copy.txt test_moved.txt
cat test.txt
more test.txt
head -n 5 test.txt
tail -n 5 test.txt
rm test_moved.txt
