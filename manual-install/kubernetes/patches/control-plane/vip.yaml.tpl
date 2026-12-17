{{- /*
  The VIP is the host of clusterEndpoint in topf.yaml, held on the same link
  the node gets its address on (node-ip.yaml.tpl). .ClusterEndpoint is a URL
  struct without methods, so the brackets and port are stripped from .Host.
*/ -}}
{{- $vip := .ClusterEndpoint.Host }}
{{- if hasPrefix "[" $vip }}
{{- $vip = regexReplaceAll `^\[(.*)\](:[0-9]+)?$` "${1}" $vip }}
{{- else }}
{{- $vip = regexReplaceAll `:[0-9]+$` "" $vip }}
{{- end }}
---
apiVersion: v1alpha1
kind: Layer2VIPConfig
name: {{ $vip | quote }}
link: {{ index .Node.Data "link" | default .Data.link }}
