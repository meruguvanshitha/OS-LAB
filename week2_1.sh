#!/usr/bin/env bash
mkdir -p ~/25MVCSER0142/week2_1 && cd ~/25MVCSER0142/week2_1
touch sample.txt
ls -l sample.txt
umask
chmod u+x sample.txt
ls -l sample.txt
chmod g+w,o-r sample.txt
ls -l sample.txt
chmod 755 sample.txt
ls -l sample.txt
chmod 644 sample.txt
ls -l sample.txt
sudo chown "$USER:$USER" sample.txt
ls -l sample.txt
umask 027
touch masked_file.txt
ls -l masked_file.txt
umask 022
