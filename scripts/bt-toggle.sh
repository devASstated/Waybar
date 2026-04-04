#!/bin/bash
state=$(rfkill list bluetooth | grep 'Soft blocked: yes')
[ -n "$state" ] && rfkill unblock bluetooth || rfkill block bluetooth
