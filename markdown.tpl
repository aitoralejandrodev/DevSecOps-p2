# Trivy Vulnerability Report

{{- range . }}
## Target: {{ .Target }}

| Library | Vulnerability | Severity | Installed Version | Fixed Version |
|---|---|---|---|---|
{{- range .Vulnerabilities }}
| {{ .PkgName }} | {{ .VulnerabilityID }} | {{ .Severity }} | {{ .InstalledVersion }} | {{ .FixedVersion }} |
{{- end }}
{{- end }}