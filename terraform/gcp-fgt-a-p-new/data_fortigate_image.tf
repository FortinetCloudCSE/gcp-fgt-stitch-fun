locals {
  fortigate_image_prefix          = var.fortigate_license_type == "payg" ? "fortinet-fgtondemand" : "fortinet-fgt"
  fortigate_image_version_pattern = var.fortigate_version == "latest" ? "[0-9]+" : "${var.fortigate_version}[0-9]+"
}

data "google_compute_image" "fortigate" {
  project     = "fortigcp-project-001"
  filter      = "(name eq ^${local.fortigate_image_prefix}-${local.fortigate_image_version_pattern}-[0-9]{8}-[0-9]+-w-license$) (status eq READY)"
  most_recent = true
}
