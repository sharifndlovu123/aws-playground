#!/usr/bin/env pwsh

echo "== SAM builds"

sam build `
--template-file "template.yaml"