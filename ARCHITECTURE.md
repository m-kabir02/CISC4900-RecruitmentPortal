# Architecture & Deployment Guide

## Overview
Because this system is built on the Appian low-code platform, application design objects (Interfaces, Process Models, Record Types, and Expression Rules) are deployed and version-controlled natively within the Appian workspace, while metadata, documentation, and task boards are managed through this GitHub repository.

## Core Modules
1. **Candidate Portal Interface:** Public-facing submission UI with real-time validation.
2. **Reviewer Dashboard:** Split-pane interface allowing evaluators to score and transition applicant statuses.
3. **Automated Process Models:** Backend orchestration handling notification emails, task assignments, and data syncs.
