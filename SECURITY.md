# Security policy

Please do not report exploitable vulnerabilities in public issues.

Until a dedicated security contact is published, report suspected vulnerabilities privately to the repository maintainers through GitHub's **Report a vulnerability** feature (if enabled). Include affected versions, impact, reproduction steps, and any suggested mitigation. Do not include credentials or unrelated private data.

borch runs local toolchain commands and reads/writes project files. Treat plans and project configuration as untrusted input, keep borch updated, and review generated CI/deployment scripts before using them with production credentials.
