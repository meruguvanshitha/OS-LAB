#!/usr/bin/env bash
mkdir -p ~/25MVCSER0142/week2_2 && cd ~/25MVCSER0142/week2_2
ps
ps -ef | head -n 15
sleep 30 &
jobs
bg %1
jobs
fg %1
sleep 30 &
kill %1
jobs
