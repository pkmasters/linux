# sudo nano /etc/step-ca/templates/certs/x509/rsa-leaf.tpl

{{- if not (typeIs "*rsa.PublicKey" .Insecure.CR.PublicKey) }}
  {{- fail "Only RSA public keys are permitted" }}
{{- end }}
{{- if lt .Insecure.CR.PublicKey.Size 256 }}
  {{- fail "RSA key size must be at least 2048 bits" }}
{{- end }}
{
  "subject": {{ toJson .Subject }},
  "sans": {{ toJson .SANs }},
  "keyUsage": ["digitalSignature", "keyEncipherment"],
  "extKeyUsage": ["serverAuth", "clientAuth"]
}
