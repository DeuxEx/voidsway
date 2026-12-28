#!/bin/bash


#chmod +x myscript.sh
#./myscript.sh one
#./myscript.sh two
#./myscript.sh three


#mkdir $HOME/Pictures



# Define your three different functions
function_one() {
	createdir=$HOME/Pictures/$(date +%Y-%m-%d)
	createfile=$(date +%Y_%m_%d_%H%M_%N).png
    tmpfile=$createdir/$createfile
	touch $tmpfile
	mkdir -p $createdir
	grimshot savecopy area $tmpfile
	echo "Area screenshot taken" > "${XDG_RUNTIME_DIR:-/tmp}/ironbar.pipe"
}



function_two() {
    createdir=$HOME/Pictures/$(date +%Y-%m-%d)
	createfile=$(date +%Y_%m_%d_%H%M_%N).png
	tmpfile=$createdir/$createfile
	touch $tmpfile
    mkdir -p $createdir
    grimshot savecopy screen $tmpfile
	echo "Screen screenshot taken" > "${XDG_RUNTIME_DIR:-/tmp}/ironbar.pipe"
}



function_three() {
    createdir=$HOME/Pictures/$(date +%Y-%m-%d)
	createfile=$(date +%Y_%m_%d_%H%M_%N).png
	tmpfile=$createdir/$createfile
    touch $tmpfile
    mkdir -p $createdir
    grimshot savecopy window $tmpfile
	echo "Window screenshot taken" > "${XDG_RUNTIME_DIR:-/tmp}/ironbar.pipe"
}



# Check the first argument passed to the script ($1)
case "$1" in
    "one")
        function_one
        ;;
    "two")
        function_two
        ;;
    "three")
        function_three
        ;;
    *)
        echo "Usage: $0 {one|two|three}"
        exit 1
        ;;
esac
