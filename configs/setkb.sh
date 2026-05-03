#!/bin/bash
sleep 2
setxkbmap -layout "us,ru,ua" -variant ",winkeys," -option "grp:alt_shift_toggle"
setxkbmap -query
