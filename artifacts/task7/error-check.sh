#!/bin/bash

echo "Checking required file..."

if [ -f "system-info.sh" ]; then
    echo "Required file found."
    exit 0
else
    echo "Error: Required file is missing."
    exit 1
fi
