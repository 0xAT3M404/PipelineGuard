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

  read -r -p "Choose an option:"  choice
  echo "your choice is" $choice 
  case "$choice" in
  1)
   if  selected_repo=$(select_repository);then
        echo "success:$selected_repo"
   else 
        echo " "selection failed"
   fi
  ;;
  2)
   if  workflows=$(Discoverworkflows $selected_repository) ; then 
       echo "Success:$workflows"
   else 
    echo "workflows discovery failed"     
   fi
  ;;
  3)
  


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
