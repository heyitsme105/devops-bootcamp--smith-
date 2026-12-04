#!/bin/bash

filename="system-info.sh"

if [ -f "$filename" ]; then
    echo "Success: $filename exists."
else
    echo "Error: $filename was not found."
fi

echo "File check completed."
