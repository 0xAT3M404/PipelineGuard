#!/bin/bash

validateWorkflows() {

    if command -v actionlint >/dev/null 2>&1; then
        echo "actionlint is installed" >&2
    else
        echo "actionlint isn't installed" >&2
        return 1
    fi

    local passed=0
    local failed=0
    local workflows=("$@")

    if [[ ${#workflows[@]} -eq 0 ]]; then
        echo "No workflows were provided" >&2
        return 1
    fi

    for workflow in "${workflows[@]}"; do

        if actionlint "$workflow"; then
            echo "$workflow: workflow passed"
            ((passed++))
        else
            echo "$workflow: workflow has errors"
            ((failed++))
        fi

    done

    printf "\n========== VALIDATION SUMMARY ==========\n"
    printf "Passed: %d\n" "$passed"
    printf "Failed: %d\n" "$failed"
    printf "========================================\n"
}
