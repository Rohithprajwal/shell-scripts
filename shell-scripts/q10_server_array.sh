#!/bin/bash
# Q10: Array of servers with index
servers=(web01 web02 db01 app01 cache01)
for i in "${!servers[@]}"; do
    echo "Index $i: ${servers[$i]}"
done
