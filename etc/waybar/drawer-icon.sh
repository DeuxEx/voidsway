#!/usr/bin/env sh

expanded() { echo '{"alt": "expanded"}'; }
collapsed() { echo '{"alt": "collapsed"}'; }

trap expanded USR1
trap collapsed USR2

# Start in collapsed state
collapsed

while true; do
    sleep 1000 &
    wait $!
done
