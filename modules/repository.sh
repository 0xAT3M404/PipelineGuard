
#!/bin/bash

select_repository() {
    read -r -p "Give me the repository full path: " repo

    # Check if input is empty
    if [[ -z "$repo" ]]; then
        echo "❌ Empty path" >&2
        return 1
    fi

    # Check if folder exists
    if [[ -d "$repo" ]]; then
        echo "✅ The folder exists" >&2
    else
        echo "❌ There is no folder with that name" >&2
        return 1
    fi

    # Check if it is a Git repository
    if git -C "$repo" rev-parse --is-inside-work-tree &>/dev/null; then
        echo "✅ This is a valid Git repository" >&2
    else
        echo "❌ There is no repository related to this path" >&2
        return 1
    fi
    echo " ✅ repository successfully selected" >&2
    echo "$repo"
    return 0
}
