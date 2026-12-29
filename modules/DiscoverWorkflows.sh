#!/bin/bash
Discoverworkflows(){
  if [[ -z $1"/.github" ]]; then
     echo " there s no workflows directory " >&2
     return 1;
  fi 
   local workflows=()
  
   for file in $(find "$1/.github/workflows" -type f -name "*.yml" -o -name "*.yaml");do
      workflow+=("$(basename "$file")")
   done 
   if [[ ${#workflows[0]} -eq 0]];then 
         echo  "no  workflows found " >&2
         return 1
   fi
   printf '%s\n' "${workflows[@]}" 
   return 0
} 
