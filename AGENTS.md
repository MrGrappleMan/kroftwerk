# Project information

Instructions for agents, power users, contributors and explorers,

KroftWerk or kroftwerk aims to bring a productive software development experience to macOS and Linux.

## Tactics on how it is made productive

- Adjusting system visuals for responsiveness and clarity for low friction
- Minimizing areas of adjustment that are irrelevant. This is for security, detereminism and user focus

## Reference Manuals

### General and Linux

[Manned](https://manned.org/)
[sysctl explorer](https://sysctl-explorer.net/)

### macOS

- [vitorgalvao's manpages](https://github.com/vitorgalvao/macos-man-pages)
- [manp.gs](https://manp.gs/mac/)
- [SS64](https://ss64.com/mac/)
- [UNIX manual](https://www.unix.com/man-pages/osx)
- [DSSW](https://www.dssw.co.uk/reference)

## Converting system units to plist files

```mermaid
flowchart TD
    A["Start: systemd Unit File (.service / .timer)"] --> B{"Identify Unit Scope"}
    
    B -- "System-wide (/etc/systemd/system)" --> C["Target: /Library/LaunchDaemons/ (runs as root)"]
    B -- "User-level (~/.config/systemd/user)" --> D["Target: ~/Library/LaunchAgents/ (runs on login)"]
    
    C --> E["Create XML Skeleton & Reverse-DNS Label<br/>(Name= → &lt;key&gt;Label&lt;/key&gt;)"]
    D --> E
    
    E --> F["Map Execution & Arguments<br/>(ExecStart= → &lt;key&gt;ProgramArguments&lt;/key&gt; array)"]
    
    F --> G["Map Environment & Directory<br/>• WorkingDirectory= → WorkingDirectory<br/>• Environment= → EnvironmentVariables dict"]
    
    G --> H{"Determine Trigger & Lifecycle"}
    
    H -- "Always-on Daemon" --> I["• WantedBy=multi-user.target → RunAtLoad: true<br/>• Restart=always → KeepAlive: true"]
    H -- "Scheduled (.timer)" --> J["• OnCalendar= → StartCalendarInterval dict<br/>• OnUnitActiveSec= → StartInterval integer"]
    H -- "Path / Socket Watch" --> K["• PathChanged= → WatchPaths array<br/>• ListenStream= → Sockets dict"]
    
    I --> L["Map Logging & User Context<br/>• StandardOutput= → StandardOutPath<br/>• StandardError= → StandardErrorPath<br/>• User= → UserName (Daemons only)"]
    J --> L
    K --> L
    
    L --> M["Validate Syntax & Permissions<br/>• Run: plutil -lint com.example.service.plist<br/>• Set: chown root:wheel & chmod 644 (if Daemon)"]
    
    M --> N["Load into launchd<br/>• System: sudo launchctl bootstrap system /Library/LaunchDaemons/...<br/>• User: launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/..."]

```
