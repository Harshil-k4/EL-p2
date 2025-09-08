output "instance_name" {
  value = google_compute_instance.web.name
}

output "instance_ip" {
  value = google_compute_instance.web.network_interface[0].access_config[0].nat_ip
}

output "instance_zone" {
  value = google_compute_instance.web.zone
}
