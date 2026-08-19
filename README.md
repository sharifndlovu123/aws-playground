# AWS Testing & Solutions Architecture Lab

Hi, I'm Sharif Ndlovu. This repository is my hands-on AWS practice lab — a working notebook of scripts, templates, and small projects I've built while studying for and applying AWS Solutions Architect skills in the real world.

It's not a single polished application. It's evidence of breadth: dozens of AWS services explored through the CLI, Infrastructure as Code, and SDKs, with notes on how and why each piece works.

## What's in here

- **~60 AWS services covered**, each in its own folder — compute (EC2, Lambda, ECS, EKS, Batch), storage (S3, EBS, EFS, Storage Gateway), databases (RDS, DynamoDB, DocumentDB, Keyspaces, MemoryDB), networking (VPC, Route 53, ALB/ELB, Transit Gateway), and more (see the full directory listing at the repo root).
- **Infrastructure as Code**, compared side-by-side in [`iac/`](iac/): the same kind of stack built with CloudFormation, AWS CDK (TypeScript), Terraform, and Pulumi.
- **AWS CLI deep dives** in [`aws_cli/`](aws_cli/): pagination, filtering with JMESPath/`jq`/`yq`, output formats, waiters, query chaining, and CLI skeletons/wizards.
- **SDK examples** in multiple languages ([`sdk/`](sdk/) for Java/Ruby, plus Python and Rust used elsewhere, e.g. [`lambda/rust`](lambda/rust)).
- **Per-topic README/notes files** throughout the tree, documenting what each example demonstrates and why it's useful.

## Why this repo exists

I use this space to test AWS features methodically — spinning services up, breaking them, reading the errors, and writing down what I learned — rather than just reading documentation. It reflects how I approach unfamiliar systems: build a small working example, understand the failure modes, then generalize.

## Notes for reviewers

- This is a personal learning repo, not production code — expect exploratory scripts, one-off templates, and inconsistent polish across folders.
- Most examples are self-contained; look for a `README.md` (or occasionally `docs.txt`) inside a given service folder for setup/cleanup steps.
- Nothing here holds real credentials or account-specific secrets — `.env`, `.pem`, and CLI configs are gitignored, and any AWS account IDs shown in examples are the placeholder `123456789012`.

## Contact

- Email: sharifndlovu@gmail.com
