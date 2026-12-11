# HR Recruitment Portal (HRP) — CISC 4900 Capstone

## Overview
The **HR Recruitment Portal (HRP)** is an internal Appian application rebuilt in **Appian Community Edition (v26.9)** for CISC 4900 (Fall 2026), inspired by internship recruitment workflows at NYC OMB. It replaces fragmented manual tracking and rigid legacy processes with a centralized system for submitting and governing internship position requests, browsing openings and submitting applications, reviewing candidates with inline document viewing, flagging multi-role candidate conflicts, and partitioning candidate documents in Appian Knowledge Center.

## Architecture & Workspaces
* **Careers Portal (`HRP_InternshipPortal`):** Three-pane internship browser and application intake form with keyword, taskforce, and internship level filtering, filter reset, required-field and email-confirmation validation, `a!submitUploadedFiles()` file commitment, `local!isSubmitting` double-submission protection, and a submission confirmation banner.
* **Taskforce Workspace (`HRP_TaskforceSite`):** Department-focused workspace for reviewing unit applicants, inspecting candidate profiles and inline resumes/cover letters, applying batch or individual review stage updates, viewing multi-role conflict indicators, and submitting new position requisitions.
* **PMA Workspace (`HRP_PmaSite`):** Centralized governance hub for approving, editing, closing, and reopening position requests, provisioning position folders when needed, mediating multi-role candidate conflicts, and recording final hiring decisions.

## Data Model & Document Partitioning
* **Synced Record Types:**
  * `HRP_Position_Request` — tracks position details, status, taskforce/unit metadata, comments, and `folderid`.
  * `HRP_Applicant_Profile` — stores candidate contact, academic, and demographic fields, `folderid`, and `activeconsiderationcount` (linked via `applicantid` and deduplicated by email during intake).
  * `HRP_Application_Submission` — tracks individual applications, statuses, and document IDs (`resumeid`, `coverletterid`), linked to positions (`positionid`) and applicant profiles (`applicantid`).
* **Knowledge Center Folder Hierarchy:** Organizes files under `HRP Root Documents` → `[PositionID] - [Job Title]` → applicant folder containing uploaded resume and cover letter documents, provisioned via `HRP_PM_Create_Position_Folder_v2` and `HRP_PM_Submit_Intern_Application` (with `HRP_PM_Cleanup_Folders` available for test environment cleanup).
* **Weekly Digest Notifications:** Uses `HRP_PM_Weekly_Digest` to batch weekly recruitment updates instead of sending noisy real-time per-change alerts.

## Version Control & Data Privacy
* **Appian Native Version Control:** Appian natively manages object versioning, revision history, and deployment/object dependencies directly inside the Appian platform, eliminating the need for an external Git repository or separate project board for this solo build.
* **Data Security & Privacy:** Because this project connects to NYC OMB internship workflows, underlying source code, environment details, and agency data are kept private in accordance with municipal data security and privacy policies.
