#!/bin/bash
Discoverworkflows($repo){
  if [[ -z "$repo/.github" ]]; then
     echo " there s no workflows directory " >&2
     return 1;
  fi 
  if [[ -z "$repo/.github/workflows ]]; then
     echo "there is no workflows directory" >&2
     return 1 ;
  fi
   echo "workflows of the repository  $repo" > ../data/listofworkflows.txt
   find "$repo/.github/workflows" -type f -name "*.yml" -o -name "*.yaml" >> \ ../data/listofworkflows.txt
   cat "$(../data/listofworkflows.txt -r 2:)"
   return 0
} 
