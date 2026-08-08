{{/*
Expand the name of the chart.
*/}}
{{- define "agentplane.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "agentplane.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Chart label.
*/}}
{{- define "agentplane.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "agentplane.labels" -}}
helm.sh/chart: {{ include "agentplane.chart" . }}
{{ include "agentplane.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels for the control plane.
*/}}
{{- define "agentplane.selectorLabels" -}}
app.kubernetes.io/name: {{ include "agentplane.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: control-plane
{{- end }}

{{/*
Selector labels for the runner.
*/}}
{{- define "agentplane.runner.selectorLabels" -}}
app.kubernetes.io/name: {{ include "agentplane.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: runner
{{- end }}

{{/*
ServiceAccount name.
*/}}
{{- define "agentplane.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "agentplane.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Secret name holding DSNs / runner token.
*/}}
{{- define "agentplane.secretName" -}}
{{- if .Values.secrets.existingSecret }}
{{- .Values.secrets.existingSecret }}
{{- else }}
{{- include "agentplane.fullname" . }}
{{- end }}
{{- end }}

{{/*
Validate tls.* when enabled. Fails helm template/install early.
*/}}
{{- define "agentplane.tls.validate" -}}
{{- if .Values.tls.enabled }}
{{- if not .Values.tls.serverSecretName }}
{{- fail "tls.enabled requires tls.serverSecretName (kubernetes.io/tls with tls.crt + tls.key)" }}
{{- end }}
{{- if not .Values.tls.caSecretName }}
{{- fail "tls.enabled requires tls.caSecretName (Secret key ca.crt)" }}
{{- end }}
{{- if or .Values.tls.http.mtls .Values.tls.grpc.mtls }}
{{- if not .Values.tls.clientSecretName }}
{{- fail "tls.*.mtls requires tls.clientSecretName (kubernetes.io/tls with runner client cert)" }}
{{- end }}
{{- end }}
{{- if and .Values.tls.http.mtls (not .Values.tls.http.enabled) }}
{{- fail "tls.http.mtls requires tls.http.enabled" }}
{{- end }}
{{- if .Values.tls.http.mtls }}
{{- fail "tls.http.mtls is not supported by this chart's default httpGet probes (kubelet cannot present a client cert) -- this will permanently fail health checks" }}
{{- end }}
{{- if and .Values.tls.grpc.mtls (not .Values.tls.grpc.enabled) }}
{{- fail "tls.grpc.mtls requires tls.grpc.enabled" }}
{{- end }}
{{- end }}
{{- end }}

{{- define "agentplane.tls.mountPath" -}}
{{- default "/etc/agentplane/tls" .Values.tls.mountPath }}
{{- end }}

{{- define "agentplane.tls.serverDir" -}}
{{- printf "%s/server" (include "agentplane.tls.mountPath" .) }}
{{- end }}

{{- define "agentplane.tls.caDir" -}}
{{- printf "%s/ca" (include "agentplane.tls.mountPath" .) }}
{{- end }}

{{- define "agentplane.tls.clientDir" -}}
{{- printf "%s/client" (include "agentplane.tls.mountPath" .) }}
{{- end }}

{{- define "agentplane.httpScheme" -}}
{{- if and .Values.tls.enabled .Values.tls.http.enabled -}}https{{- else -}}http{{- end -}}
{{- end }}
