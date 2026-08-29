#!/bin/bash

find . -type f -name "*.d" \
    -exec sh -c 'echo "File name: {}" && cat {} | grep "TODO"' \;
