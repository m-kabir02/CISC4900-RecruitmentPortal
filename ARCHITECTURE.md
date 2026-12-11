## Architecture & Deployment Guide

### Overview
Because this system is built on the Appian low-code platform, application design objects (Interfaces, Process Models, Record Types, and Expression Rules) are deployed and version-controlled natively within Appian Community Edition (v26.9), where Appian tracks object revisions, dependencies, and process execution directly inside the workspace. Rather than relying heavily on external Git repositories or a separate project tracking board for this solo build, project notes, time logs, and presentation artifacts are maintained separately while underlying code and environment details remain private due to NYC OMB data security and privacy considerations.

### Core Modules & Workspaces
* **Careers Portal (`HRP_InternshipPortal`):** Three-pane internship browser and application intake form featuring keyword, taskforce, and internship level filtering, filter reset, required-field and email-confirmation validation, `a!submitUploadedFiles()` file commitment, `local!isSubmitting` double-submission lock protection, and a submission confirmation banner.
* **Taskforce Workspace (`HRP_TaskforceSite`):** Department-level review interface for inspecting unit applicants, viewing candidate profiles and inline resumes/cover letters, applying batch or individual review stage updates, monitoring multi-role conflict alerts, and submitting new position requisitions.
* **PMA Workspace (`HRP_PmaSite`):** Centralized governance hub for approving, editing, closing, and reopening position requests, provisioning position folders when needed, mediating multi-role candidate conflicts across roles, and recording final hiring selections.

### Data Fabric, Storage & Process Models
* **Synced Record Types:** `HRP_Position_Request`, `HRP_Applicant_Profile` (deduplicated by email with `activeconsiderationcount` and `folderid`), and `HRP_Application_Submission` (linked via `positionid` and `applicantid`, with document IDs and status tracking).
* **Knowledge Center Folder Partitioning:** Stores files under `HRP Root Documents` → `[PositionID] - [Job Title]` → applicant folder containing uploaded resume and cover letter files, supported by position folder creation on approval/reopen and `HRP_PM_Cleanup_Folders` for test folder removal.
* **Automated Process Models:** Orchestrates application intake and folder/file placement (`HRP_PM_Submit_Intern_Application`), position folder provisioning and status activation (`HRP_PM_Create_Position_Folder_v2`), and batched weekly recruitment summaries (`HRP_PM_Weekly_Digest`).
