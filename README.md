# Salesforce Org Bridge

A GitHub Actions-based bridge for running Salesforce CLI tasks against an explicitly authorized Salesforce org.

## Current status
- Salesforce CLI runs on GitHub-hosted Ubuntu runners.
- Workflow is manually triggered from the Actions tab.
- Authentication uses the GitHub Actions secret `SFDX_AUTH_URL`.
- Default operation is a read-only org identity check.
- Deployment is an explicit workflow input, never the default.

## Repository layout
```text
.github/workflows/salesforce-cli.yml
config/project-scratch-def.json
force-app/main/default/classes/BridgeHealthCheck.cls
force-app/main/default/classes/BridgeHealthCheck.cls-meta.xml
scripts/org-info.sh
sfdx-project.json
.gitignore
```

## One-time setup
1. Open **Settings → Secrets and variables → Actions**.
2. Add a repository secret named `SFDX_AUTH_URL`.
3. Store the SFDX authorization URL for the intended Developer Org. Treat it like a password.
4. Open **Actions → Salesforce CLI Bridge → Run workflow**.
5. Choose `org-info` for the first test.

Generate an auth URL on a trusted machine where Salesforce CLI is already authenticated:
```bash
sf org display --target-org YOUR_ORG_ALIAS --verbose
```
Use the `Sfdx Auth Url` value from the output as the secret. Do not paste it into chat or commit it to Git.

## Workflow operations
- `org-info`: read-only org identity check.
- `soql`: runs the supplied SOQL query.
- `retrieve`: retrieves the selected metadata type (for example `ApexClass` or `CustomObject:Account`).
- `apex-test`: executes Apex tests in the org.
- `deploy-validation`: validates the checked-in source without committing deployment.
- `deploy`: deploys the checked-in `force-app` source. Select only when intentionally deploying.

## Security
This repository is public. Never commit SFDX auth URLs, access/refresh tokens, passwords, private keys, local auth files, or customer data. Credentials belong only in GitHub Actions Secrets. The workflow grants only `contents: read`.

## Limitations
The ChatGPT GitHub integration can manage repository files but does not expose Actions secret management or workflow-dispatch in this connection. Add the secret and start the first run from GitHub's UI.