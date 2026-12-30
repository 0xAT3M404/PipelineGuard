#!/bin/bash

for file in ./modules/*.sh; do
    # shellcheck source=/dev/null
    source "$file"
done

selected_repo=""
workflows=()

while true; do

    echo "================================="
    echo "       PIPELINEGUARD"
    echo "    CI/CD Security Auditor"
    echo "================================="

    echo "1. Select a repository"
    echo "2. Discover GitHub Actions workflows"
    echo "3. Validate workflows (actionlint)"
    echo "4. Check GitHub Actions permissions"
    echo "5. Scan for exposed secrets (Gitleaks)"
    echo "6. Generate security report"
    echo
    echo "0. Exit"

    read -r -p "Choose an option: " choice

    echo "Your choice is $choice"

    case "$choice" in

        1)
            if selected_repo=$(select_repository); then
                workflows=()
                echo "Success: $selected_repo"
            else
                echo "Repository selection failed"
            fi
            ;;

        2)
            if [[ -z "$selected_repo" ]]; then
                echo "Select a repository first" >&2
            elif mapfile -t workflows < <(Discoverworkflows "$selected_repo"); then
                if [[ ${#workflows[@]} -eq 0 ]]; then
                    echo "No workflows discovered" >&2
                else
                    echo "Discovered ${#workflows[@]} workflows"
                fi
            fi
            ;;

        3)
            if [[ ${#workflows[@]} -eq 0 ]]; then
                echo "Discover workflows first" >&2
            else
                validateWorkflows "${workflows[@]}"
            fi
            ;;

        4)
            if [[ ${#workflows[@]} -eq 0 ]]; then
                echo "Discover workflows first" >&2
            elif permissions=$(checkpermissions "${workflows[@]}"); then
                echo "Success: these are the permissions:"
                echo "$permissions"
            else
                echo "Permission audit failed"
            fi
            ;;

        5)
            if [[ -z "$selected_repo" ]]; then
                echo "Select a repository first" >&2
            else
                scan_exposed_secrets "$selected_repo"
            fi
            ;;

        6)
            echo "Security report generation is not implemented yet."
            ;;

        0)
            echo "Goodbye :3"
            exit 0
            ;;

        *)
            echo "Invalid option"
            ;;
    esac
done
