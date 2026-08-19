#!/usr/bin/env bash

#Requires homebrew
## convert and update at the same time
```
aws iam create-policy-version \
--policy-arn p-examplepolicyid111 \
--policy-document "(yq -o json policy.yml)"\
--set-as-default
```

run ./update