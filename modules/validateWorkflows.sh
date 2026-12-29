validateWorkflows(){
  if command -v actionlint >/dev/null 2>&1 ; then
      echo " actionlint is installed" >&2
  else 
      echo "actionlint isnt installed" >&2
      return 1
  fi
  local positive=0
  local negative =0
  local workflows=$1
  if [[ ${#workflows[@]} -eq 0 ]] ;then
     echo "no workflow was provided" >&2
      return 1
  fi
  for workflow in "${workflows[@]}"; do
      if actionlint "$workflow";then
        echo "$workflow :workflow passed"
        $positive++ 
      else 
        echo "$workflow : workflow has errors" 
        $negative ++
      fi 
      printf "\n========== VALIDATION SUMMARY ==========\n" 
      printf "Passed: %d\n" "$passed"
      printf "Failed: %d\n" "$failed"
      printf "========================================\n" 

}

