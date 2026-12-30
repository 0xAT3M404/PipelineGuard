#!/bin/bash

scan_exposed_secrets() {

    # 1. Check if Gitleaks is installed
    if command -v gitleaks >/dev/null 2>&1 ; then 
         echo "gitleaks is installed"
    else 
        echo "gitleaks is not installed" >&2
        return 1
    fi
       
    # 2. Check if a repository path was provided
    local repo="$1"
    if [[ -z "$repo" ]] ; then
       echo "no repository were provided " >&2
       return 1
    fi
    if [[ ! -d "$repo" ]];then
      echo " Repository path is not a Directory" >&2
      return 1
    fi
    if ! git -C "$repo" rev-parse --is-inside-work-tree >/dev/null 2>&1;then
      echo "the provided path is not a git repository" >&2
      return 1
    fi
    echo " starting secret scaning ... " >&2
   local repo_name
   repo_name=$(basename "$repo")
   local report_dir="data/scan_results/$repo_name"
   local report_file="$report_dir/gitleaks.json"
   if ! mkdir -p "$report_dir"; then
       echo "Could not create report directory." >&2
       return 1
   fi
   rm -f "$report_file"
   gitleaks git \
    --redact \
    --report-format json \
    --report-path "$report_file" \
    "$repo"

local scan_status=$?

if [[ -f "$report_file" ]]; then
    echo "Gitleaks scan results:"
    cat "$report_file"
else
    echo "Gitleaks did not generate a report." >&2
fi


if [[ $scan_status -eq 0 ]]; then
    echo "Scan completed: no leaks found."
elif [[ $scan_status -eq 1 ]]; then
    echo "Potential leaks detected or scan error. Investigate."
else
    echo "Gitleaks execution failed."
fi

return "$scan_status"
}
