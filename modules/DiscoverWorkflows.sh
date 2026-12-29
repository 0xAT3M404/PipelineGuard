#!/bin/bash
Discoverworkflows(){
  if [[ ! -d "$1/.github/workflows" ]]; then
     echo " there s no workflows directory " >&2
     return 1;
  fi 
   local workflows=()
  local file
   while IFS= read -r -d '' file ; do
        workflows+=("$(basename "$file")")
   done < <(find "$1/.github/workflows" -type f \
    \( -name '*.yml' -o -name '*.yaml' \) -print0)
   if [[ ${#workflows[@]} -eq 0 ]];then 
         echo  "no  workflows found " >&2
         return 1
   fi
   printf '%s\n' "${workflows[@]}" 
   return 0
} 
