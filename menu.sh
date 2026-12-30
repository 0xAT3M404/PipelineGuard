#!/bin/bash
for file in ./modules/*.sh ; do
   source "$file" 
done
while true ; do
  echo "=================================
       PIPELINEGUARD
   CI/CD Security Auditor
=================================

1. Select a repository
2. Discover GitHub Actions workflows
3. Validate workflows (actionlint)
4. Check GitHub Actions permissions
5. Scan for exposed secrets (Gitleaks)
6. Generate security report

0. Exit"
  selected_repo=""
  workflows=()
  read -r -p "Choose an option:"  choice
  echo "your choice is" $choice 
  case "$choice" in
  1)
   if  selected_repo=$(select_repository);then
        echo "success:$selected_repo"
   else 
        echo "selection failed"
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
   if [[ ${#workflows[@]} -eq 0 ]];then
       echo "Discover Workflows First" >&2
   else
      validateWorkflows "${workflows[@]}"
   fi


   ;;
  4) 
    if permissions=$(checkpermissions $workflows);then
       echo "success: these are the permissions:"
       echo " $permissions"
    else 
        echo "permission audit failed"
    fi
  ;;
  5)
    scan_exposed_secrets "$selected_repo"


  ;;
  6)
 


  ;;
  0)  
  echo "Goodbye :3O"
  exit 0
  ;;
  *) 
   echo "invalide option"
  ;;
  esac
done  
