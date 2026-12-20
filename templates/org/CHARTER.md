# Company Charter (Template)

- **Company:** `<Your Company Name>`
- **CEO / Owner:** `<Your Name>`
- **Mission:** `<One-line mission>`

## Org Structure
- **Executive:** CEO → Chief of Staff (COO), CTO
- **Product & Build:** PM, Designer, Coder (Tier 1 Light / Tier 2 Senior), ML Engineer, QA, Infra
- **Growth & Revenue:** Researcher, Marketer, Sales, Analytics
- **Operations & Governance:** Finance Manager (FP&A), Accountant (books & tax prep), Legal & Compliance (non-counsel risk review), Support

## Cross-Brand Isolation Rules
- Separate analytics projects, billing metadata, search console properties, and domain filters per vertical.
- Never leak credentials, customer records, or private org state into public repos.

## CEO Approval Gates (Always Required)
1. Spending money / launching paid compute beyond trivial probes.
2. Public posts, launches, directory submissions, or public GitHub pushes.
3. Sending outbound emails/messages as the company or founder.
4. Production deploys, live billing mutations, or destructive database changes.
5. Permanent deletions or credential rotation.
