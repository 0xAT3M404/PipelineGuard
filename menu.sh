#!/bin/bash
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
   read -r -p "give me the repository name" repo
   echo "you selected this repository" $(realpath $repo)
   /bin/bash select.sh "$repo"
  ;;
  2)
  
  ;;
  3)
  


   ;;
  4) 
  

  ;;
  5)
  


  ;;
  6)
 


  ;;
  0)  
  echo "Goodbye :3 "
  exit 0
  ;;
  *) 
   echo "invalide option"
  ;;
  esac
done  
