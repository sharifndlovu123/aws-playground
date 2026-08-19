# Transit Gateway

A Transit Gateway acts as a network hub connecting multiple VPCs (and optionally on-premises networks via VPN/Direct Connect) in a hub-and-spoke topology, so you don't need a full mesh of VPC peering connections.

## Setup overview

1. **Create a Transit Gateway** — VPC console → Transit Gateways → Create Transit Gateway. Leave the Amazon-side ASN as default unless you have specific requirements; DNS support and VPN ECMP support are usually left enabled.
2. **Attach VPCs** — Transit Gateway Attachments → Create attachment → choose VPC, then pick one subnet per AZ for high availability. Repeat per VPC.
3. **Configure route tables** — Transit Gateway Route Tables → associate each attachment, then enable route propagation per attachment.
4. **Update each VPC's route table** — add a route from the other VPC's CIDR block, targeting the Transit Gateway.
5. **Security groups** — make sure they allow traffic from the CIDR blocks of the other connected VPCs.

## Hands-on walkthrough

### Create two VPCs

- Public subnet in each, no VPC endpoints
- `vpc-a`: `10.0.0.0/16`
- `vpc-b`: `12.0.0.0/16`

### Create the Transit Gateway

- Name it, ignore the ASN (defaults), skip CIDR blocks.

### Attach both VPCs

- Transit Gateway Attachments → create one per VPC, naming each and setting its gateway + VPC. You should end up with two attachments.

### Set up routes

- For each VPC's route table: add a route from the *other* VPC's CIDR block to the Transit Gateway (`vpc-a`'s table routes `12.0.0.0/16` → TGW, `vpc-b`'s table routes `10.0.0.0/16` → TGW).

### Launch test instances

- Use `template-a.yaml` / `template-b.yaml` — same subnet, same VPC per side (everything "A" together, everything "B" together).
- Install an Apache server on one of them.
- From the other instance:

```bash
curl ifconfig.me   # public IP
curl 169.254.169.254/latest/meta-data/local-ipv4   # private IP
```

## Troubleshooting

- Under the Transit Gateway route table, confirm route propagation is active.
- Check that security groups are open where needed on both sides.
- Confirm both VPCs have an internet gateway attached.
- Use **Reachability Analyzer** (instance-to-instance) to test the path — once it reports reachable, retry `curl` from the source instance to the target.

Transit Gateway pricing is based on the number of attachments and data processed, so keep an eye on usage while testing.
