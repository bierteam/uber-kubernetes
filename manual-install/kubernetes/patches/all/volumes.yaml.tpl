{{- /*
  The SecureBoot nodes (the control plane VMs) have a TPM to seal the LUKS keys
  to, so only they encrypt. A second document with the same name in a later
  folder replaces this one instead of merging into it, hence one template.
  https://docs.siderolabs.com/talos/v1.15/configure-your-talos-cluster/storage-and-disk-management/disk-encryption
*/ -}}
{{- $luks := `
encryption:
  provider: luks2
  keys:
    - tpm: {}
      slot: 0` -}}
---
apiVersion: v1alpha1
kind: VolumeConfig
name: EPHEMERAL
provisioning:
  diskSelector:
    match: system_disk
  maxSize: 50GiB
{{- if .Node.SecureBoot }}{{ $luks }}
---
apiVersion: v1alpha1
kind: VolumeConfig
name: STATE
{{- $luks }}
{{- end }}
---
# https://docs.siderolabs.com/kubernetes-guides/csi/local-storage
apiVersion: v1alpha1
kind: UserVolumeConfig
name: local-path-provisioner
provisioning:
  diskSelector:
    match: system_disk
  minSize: 20GiB
{{- if .Node.SecureBoot }}{{ $luks }}{{ end }}
