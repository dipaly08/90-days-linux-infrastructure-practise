# Day 06 — RPM, DNF and Repository Administration
 
## 1. Learning Objectives
 
- Understand RPM package architecture.
- Understand RPM versus DNF.
- Query installed packages and package ownership.
- Install, update, and remove packages safely.
- Search repositories and inspect package metadata.
- Understand repository configuration.
- Troubleshoot package dependency and metadata problems.
- Understand package verification and transaction history.
 
## 2. RPM Architecture
 
RPM stands for Red Hat Package Manager.
 
An RPM package contains software files, metadata, dependencies,
installation scripts, and package information.
 
Example package naming format:
 
`name-version-release.architecture.rpm`
 
Example:
 
`example-1.2-3.el8.x86_64.rpm`
 
### RPM workflow
 
```mermaid
flowchart TD
    A["RPM Package"] --> B["Package Metadata"]
    B --> C["Dependency Check"]
    C --> D["Package Installation"]
    D --> E["RPM Database"]
    E --> F["Package Query and Verification"]
