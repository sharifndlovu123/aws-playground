# filters aws cli

```bash
aws ec2 describe-instances \
--filters "Name=instance-state-name,Values=running" \ "Name=tag:Environment,Values=production" \
--query "Reservations[*].Instances[*].{ID:InstanceId,Type:InstanceType,State:State.Name,Tags:Tags}"

```
