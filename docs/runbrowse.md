# RunBrowse

`runbrowse.cmd` is the local entry point for the balance dashboard. It runs the
repository Gradle launcher and passes the port to the `balanceDashboard` task;
the official-server project is not included in this task graph by default.

```powershell
.\runbrowse.cmd
.\runbrowse.cmd 8876
$env:RUNBROWSE_PORT = '8876'
.\runbrowse.cmd
```

Gradle resolution order is:

1. A complete repository wrapper (`gradlew.bat` plus `gradle/wrapper/gradle-wrapper.jar`).
2. `GRADLE_CMD`.
3. `gradle.bat` or `gradle` on `PATH`.
4. The newest Gradle installation under `%USERPROFILE%\.gradle\wrapper\dists`.

Build the official-server extension explicitly:

```powershell
.\gradlew.bat -PincludeOfficialServer=true :officialServer
```

