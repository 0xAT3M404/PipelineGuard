#!/bin/bash

checkpermission(){
  local workflowref=("$@")
  local permissions=()
  local result
  for workflow in "${workflowref[@]}"; do
      result=$(yq '.permissions | to_entries[]' "$workflow")
      permissions+=("$workflow : $result")
  done
  printf '%s\n' "${permissions[@]}"
}
