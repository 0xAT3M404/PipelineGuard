checkpermission(){
  local worflowref=$1
  local permissions=()
  local result
  for workflow in "${workflowref[@]}"; do
      result=$(yq '.permissions | to_entries[]' "$workflow")
      permissions+=("$workflow : $result")
  done
  printf '%s\n' "${permissions[@]}"
}
