#!/bin/sh
# Show the progress of a build that writes its output to a log file.
# Used by the Makefile; plain POSIX shell, no other tools needed.
#
#   sh scripts/progress.sh LOGFILE STATUSFILE
#
# Waits until STATUSFILE contains something other than "running" (the build's
# exit code) and meanwhile shows the current step, read from latexmk's
# "Run number N of rule 'X'" lines in LOGFILE, with the elapsed time.
# In a terminal this is a spinner on one line; otherwise (CI, pipes) it prints
# one plain line per step.

log=$1
status=$2
start=$(date +%s)
step="starting"
last=""
i=0

if [ -t 1 ]; then tty=1; else tty=0; fi

current_step() {
    # The last "Run number N of rule 'X'" line names the step in progress
    line=$(grep "^Run number [0-9]* of rule '" "$log" 2>/dev/null | tail -n 1)
    [ -n "$line" ] || return
    n=$(echo "$line" | sed "s/^Run number \([0-9]*\) of rule '.*/\1/")
    rule=$(echo "$line" | sed "s/^Run number [0-9]* of rule '\([^ ']*\).*/\1/")
    case $rule in
        biber|bibtex|makeindex|makeglossaries) step="$rule (run $n)" ;;
        xdvipdfmx) step="converting to PDF" ;;
        *) step="$rule pass $n" ;;
    esac
}

while [ "$(cat "$status" 2>/dev/null)" = "running" ]; do
    current_step
    elapsed=$(( $(date +%s) - start ))
    if [ $tty = 1 ]; then
        case $(( i % 4 )) in
            0) c='|' ;; 1) c='/' ;; 2) c='-' ;; 3) c='\' ;;
        esac
        printf '\r  %s %-28s %4ss ' "$c" "$step" "$elapsed"
        i=$(( i + 1 ))
    elif [ "$step" != "$last" ] && [ "$step" != starting ]; then
        printf '  %s (%ss)\n' "$step" "$elapsed"
        last=$step
    fi
    sleep 0.2 2>/dev/null || sleep 1
done

# Clear the spinner line
[ $tty = 1 ] && printf '\r%48s\r' ''
exit 0
