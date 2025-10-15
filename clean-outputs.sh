#!/bin/bash

# Output files to be removed
file_paths=(
  "./model/compiled-model.ezkl"
	"./settings/settings.json"
	"./settings/srs"
	"./settings/vk.key"
	"./settings/pk.key"
	"./evm-verifier/src/Verifier.sol"
	"./evm-verifier/verifier-abi.json"
	"./evm-verifier/verifier-address.txt"
	"./proof/input_data.json"
	"./proof/witness.json"
	"./proof/proof.json"
)

for file in "${file_paths[@]}"; do
		rm -f "$file" && echo "Removed: $file"
done
