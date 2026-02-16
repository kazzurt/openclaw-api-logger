#!/bin/bash
# Usage: ./log-api-call.sh <model> <tokens_in> <tokens_out> <cost>

LOG_FILE="/home/kurtbot/.openclaw/workspace/api-log.json"

MODEL="$1"
TOKENS_IN="$2"
TOKENS_OUT="$3"
COST="$4"

if [ -z "$MODEL" ] || [ -z "$TOKENS_IN" ] || [ -z "$TOKENS_OUT" ] || [ -z "$COST" ]; then
    echo "Usage: $0 <model> <tokens_in> <tokens_out> <cost>"
    exit 1
fi

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Use jq if available, otherwise use simple append
if command -v jq &> /dev/null; then
    # Read, add entry, write back
    jq --arg ts "$TIMESTAMP" \
       --arg model "$MODEL" \
       --argjson tin "$TOKENS_IN" \
       --argjson tout "$TOKENS_OUT" \
       --argjson cost "$COST" \
       '. += [{timestamp: $ts, model: $model, tokens_in: $tin, tokens_out: $tout, cost: $cost}]' \
       "$LOG_FILE" > "$LOG_FILE.tmp" && mv "$LOG_FILE.tmp" "$LOG_FILE"
else
    # Fallback: manual JSON construction
    python3 -c "
import json
import sys

with open('$LOG_FILE', 'r') as f:
    data = json.load(f)

data.append({
    'timestamp': '$TIMESTAMP',
    'model': '$MODEL',
    'tokens_in': $TOKENS_IN,
    'tokens_out': $TOKENS_OUT,
    'cost': $COST
})

with open('$LOG_FILE', 'w') as f:
    json.dump(data, f, indent=2)
"
fi

echo "✓ Logged: $MODEL | ${TOKENS_IN}→${TOKENS_OUT} tokens | \$$COST"
