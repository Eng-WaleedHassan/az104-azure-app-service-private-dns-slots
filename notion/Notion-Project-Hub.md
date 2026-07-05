# Enterprise Azure App Service: VNet Integration, Private Link & Zero-Downtime Slots (AZ-104) — Notion Project Hub

> **Import into Notion:** Go to **Settings & Members → Import → Markdown & CSV**, select this folder (`notion/`), and Notion will automatically build this project hub and interactive task tracker database.

## Executive Summary
- **Repository:** `https://github.com/Eng-WaleedHassan/az104-azure-app-service-private-dns-slots`
- **Track:** Microsoft AZ-104
- **Target Region:** Saudi Arabia (Riyadh / Jeddah / Dammam) & Egypt (Cairo / Alexandria / 10th of Ramadan)
- **Owner:** Eng. Waleed Abdel Wanis Hassan ([WhatsApp +20 103 7777 823](https://wa.me/201037777823) | [CV Website](https://waleedhassan.servaspace.com))

## Real-World Scenario
Hosting internal/external customer portals for Saudi and Egyptian companies on Azure App Service Pv3 with zero public SCM/Kudu exposure, zero stored DB passwords (Managed Identity -> Key Vault), and instant slot rollback.

## Implementation Checklist
- [ ] Complete Pre-Flight Backup (Config / System State / Snapshot)
- [ ] Verify Licenses, RBAC Roles & Required Firewall Ports
- [ ] Customize Parameters & IP Subnets for KSA/Egypt Target Site
- [ ] Execute Core Deployment Scripts / Bicep / CLI Configs
- [ ] Validate Health Checks & Failover / Rollback Drill
- [ ] Complete 24-Hour Sunday Peak Business Soak & Sign-Off
