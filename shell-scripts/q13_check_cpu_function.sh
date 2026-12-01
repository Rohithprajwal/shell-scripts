#!/bin/bash
# Q13: Reusable check_cpu function
# Returns 0 if CPU is below threshold, 1 otherwise
check_cpu() {
    local cpu=$1
    local threshold=${2:-${CPU_THRESHOLD:-80}}
    if [ "$cpu" -lt "$threshold" ]; then return 0; else return 1; fi
}

read -p "Enter CPU %: " c
if check_cpu "$c"; then
    echo "SUCCESS: CPU $c% is within threshold (${CPU_THRESHOLD:-80}%)"
else
    echo "FAILURE: CPU $c% exceeds threshold (${CPU_THRESHOLD:-80}%)"
    exit 1
fi
