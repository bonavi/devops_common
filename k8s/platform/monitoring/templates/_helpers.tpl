{{- /* Метки как у объектов kube-prometheus-stack: по release Prometheus находит правила */}}
{{- define "monitoring.labels" -}}
{{- $chart := index .Subcharts "kube-prometheus-stack" -}}
{{- include "kube-prometheus-stack.labels" $chart }}
{{- end }}
