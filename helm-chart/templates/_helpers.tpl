{{- define "e-store.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "e-store.fullname" -}}
{{- printf "%s" (include "e-store.name" .) -}}
{{- end -}}

{{- define "e-store.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version -}}
{{- end -}}
