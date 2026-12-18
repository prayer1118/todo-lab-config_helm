{{- define "todo-app.fullname" -}}
{{- default .Chart.Name .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "todo-app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "todo-app.fullname" . }}
{{- end -}}

{{- define "todo-app.labels" -}}
{{ include "todo-app.selectorLabels" . }}
student-id: {{ .Values.studentId | quote }}
{{- with .Values.environment }}
app.kubernetes.io/environment: {{ . }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version }}
{{- end -}}

{{- define "todo-app.image" -}}
{{- $tag := required "image.tag is required" .Values.image.tag -}}
{{- printf "%s:%s" .Values.image.repository (toString $tag) -}}
{{- end -}}
