# Bash Automation Workflow
 
```mermaid
flowchart TD
    A[Start Script] --> B[Read Arguments]
    B --> C{Validate Input}
    C -->|Invalid| D[Display Error]
    D --> E[Exit]
    C -->|Valid| F[Collect System Information]
    F --> G[Check Linux User]
    G --> H[Execute Bash Loops]
    H --> I[Call Monitoring Functions]
    I --> J[Collect Disk and Memory]
    J --> K[Write Logs]
    K --> L[Display Results]
    L --> M[Exit Successfully]
```
