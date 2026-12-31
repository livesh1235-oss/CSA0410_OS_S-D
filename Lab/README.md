# CSA0410 – Operating Systems (Slot D) Lab Experiments

Completed and executed on **macOS 26.5 (Darwin 25.5.0, arm64 — Apple M4 Pro)**.
Each folder contains the source file (`.sh` or `.c`), captured execution output (`output.txt`), and a terminal screenshot (`screenshot.png`).

## Experiment Index (CO1: Experiments 1–15)

| S.No | Experiment | CO | Code | Output | Screenshot |
|-----:|------------|:--:|------|--------|------------|
| 1 | Implementation of Linux Commands for File and Directory Operations | CO1 | [`exp01_file_dir_ops.sh`](./Exp_01_File_Directory_Operations/exp01_file_dir_ops.sh) | [`output.txt`](./Exp_01_File_Directory_Operations/output.txt) | [`screenshot.png`](./Exp_01_File_Directory_Operations/screenshot.png) |
| 2 | Development of Shell Scripts for System Information and Resource Monitoring | CO1 | [`exp02_sysinfo.sh`](./Exp_02_System_Info_Resource_Monitoring/exp02_sysinfo.sh) | [`output.txt`](./Exp_02_System_Info_Resource_Monitoring/output.txt) | [`screenshot.png`](./Exp_02_System_Info_Resource_Monitoring/screenshot.png) |
| 3 | Implementation of Shell Scripts Using Variables, Operators, and Expressions | CO1 | [`exp03_vars_ops.sh`](./Exp_03_Variables_Operators_Expressions/exp03_vars_ops.sh) | [`output.txt`](./Exp_03_Variables_Operators_Expressions/output.txt) | [`screenshot.png`](./Exp_03_Variables_Operators_Expressions/screenshot.png) |
| 4 | Development of Shell Scripts Using Conditional Statements | CO1 | [`exp04_conditionals.sh`](./Exp_04_Conditional_Statements/exp04_conditionals.sh) | [`output.txt`](./Exp_04_Conditional_Statements/output.txt) | [`screenshot.png`](./Exp_04_Conditional_Statements/screenshot.png) |
| 5 | Development of Shell Scripts Using Loops and Functions | CO1 | [`exp05_loops_functions.sh`](./Exp_05_Loops_And_Functions/exp05_loops_functions.sh) | [`output.txt`](./Exp_05_Loops_And_Functions/output.txt) | [`screenshot.png`](./Exp_05_Loops_And_Functions/screenshot.png) |
| 6 | Implementation of File Permissions and Ownership Management in Linux | CO1 | [`exp06_permissions.sh`](./Exp_06_File_Permissions_Ownership/exp06_permissions.sh) | [`output.txt`](./Exp_06_File_Permissions_Ownership/output.txt) | [`screenshot.png`](./Exp_06_File_Permissions_Ownership/screenshot.png) |
| 7 | Implementation of System Calls for File Creation, Reading, Writing, and Deletion | CO1 | [`exp07_file_syscalls.c`](./Exp_07_File_System_Calls/exp07_file_syscalls.c) | [`output.txt`](./Exp_07_File_System_Calls/output.txt) | [`screenshot.png`](./Exp_07_File_System_Calls/screenshot.png) |
| 8 | Implementation of Process Information Retrieval Using Linux System Interfaces | CO1 | [`exp08_proc_info.c`](./Exp_08_Process_Info_Retrieval/exp08_proc_info.c) | [`output.txt`](./Exp_08_Process_Info_Retrieval/output.txt) | [`screenshot.png`](./Exp_08_Process_Info_Retrieval/screenshot.png) |
| 9 | Implementation of CPU and Memory Utilization Monitoring Scripts | CO1 | [`exp09_cpu_mem_monitor.sh`](./Exp_09_CPU_Memory_Monitoring/exp09_cpu_mem_monitor.sh) | [`output.txt`](./Exp_09_CPU_Memory_Monitoring/output.txt) | [`screenshot.png`](./Exp_09_CPU_Memory_Monitoring/screenshot.png) |
| 10 | Development of Shell Scripts for Automated File Backup and Recovery | CO1 | [`exp10_backup_recovery.sh`](./Exp_10_Automated_Backup_Recovery/exp10_backup_recovery.sh) | [`output.txt`](./Exp_10_Automated_Backup_Recovery/output.txt) | [`screenshot.png`](./Exp_10_Automated_Backup_Recovery/screenshot.png) |
| 11 | Implementation of Command Pipelines, Input Redirection, and Output Redirection | CO1 | [`exp11_pipelines_redirection.sh`](./Exp_11_Pipelines_And_Redirection/exp11_pipelines_redirection.sh) | [`output.txt`](./Exp_11_Pipelines_And_Redirection/output.txt) | [`screenshot.png`](./Exp_11_Pipelines_And_Redirection/screenshot.png) |
| 12 | Development of Shell Scripts for User Account and Group Management | CO1 | [`exp12_user_group_mgmt.sh`](./Exp_12_User_Group_Management/exp12_user_group_mgmt.sh) | [`output.txt`](./Exp_12_User_Group_Management/output.txt) | [`screenshot.png`](./Exp_12_User_Group_Management/screenshot.png) |
| 13 | Implementation of System Calls for File Metadata and Permission Modification | CO1 | [`exp13_metadata_syscalls.c`](./Exp_13_File_Metadata_Permission_Syscalls/exp13_metadata_syscalls.c) | [`output.txt`](./Exp_13_File_Metadata_Permission_Syscalls/output.txt) | [`screenshot.png`](./Exp_13_File_Metadata_Permission_Syscalls/screenshot.png) |
| 14 | Development of Shell Scripts for Log File Analysis and Error Detection | CO1 | [`exp14_log_analysis.sh`](./Exp_14_Log_File_Analysis/exp14_log_analysis.sh) | [`output.txt`](./Exp_14_Log_File_Analysis/output.txt) | [`screenshot.png`](./Exp_14_Log_File_Analysis/screenshot.png) |
| 15 | Implementation of a Menu-Driven Linux System Administration Utility | CO1 | [`exp15_sysadmin_menu.sh`](./Exp_15_Menu_Driven_SysAdmin_Utility/exp15_sysadmin_menu.sh) | [`output.txt`](./Exp_15_Menu_Driven_SysAdmin_Utility/output.txt) | [`screenshot.png`](./Exp_15_Menu_Driven_SysAdmin_Utility/screenshot.png) |

## How to Run

### Shell Scripts (`.sh`)
```bash
chmod +x Exp_01_File_Directory_Operations/exp01_file_dir_ops.sh
./Exp_01_File_Directory_Operations/exp01_file_dir_ops.sh
```
For Experiment 15, pass `--demo` for non-interactive mode, or omit it for the interactive menu.

### C Programs (`.c`)
```bash
gcc -Wall -Wextra -O2 Exp_07_File_System_Calls/exp07_file_syscalls.c -o /tmp/exp07_file_syscalls
/tmp/exp07_file_syscalls
```

## Notes on macOS Portability
- Experiments 2, 6, 8, 9, and 15 include platform checks so they run natively on **macOS** (using `sw_vers`, `sysctl`, `vm_stat`, `top`, `libproc`, and BSD `stat -f`) as well as on **Linux** (`/proc`, `free`, `nproc`, GNU `stat -c`).
- Experiment 12 inspects the current system account and safely simulates user/group lifecycle operations (`add`, `modify`, `lock`, `delete`) against a temporary local DB file rather than modifying real system accounts, while printing the corresponding Linux (`useradd`/`usermod`/`groupadd`/`userdel`) and macOS (`dscl`/`sysadminctl`) commands.
