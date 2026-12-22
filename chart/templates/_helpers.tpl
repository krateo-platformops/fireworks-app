{{/* The objects' name: the composition's name when Krateo installs the chart, so they are found by the name the reader chose; otherwise the release name. */}}
{{- define "fireworks-app.fullname" -}}
{{- (.Values.global).compositionName | default .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "fireworks-app.labels" -}}
app.kubernetes.io/name: fireworks-app
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "fireworks-app.selector" -}}
app.kubernetes.io/name: fireworks-app
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
