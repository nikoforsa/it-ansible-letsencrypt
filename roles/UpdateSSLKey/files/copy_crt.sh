#!/bin/bash

/usr/bin/rsync -avr -e 'ssh -l root ' $1 $2:$1
