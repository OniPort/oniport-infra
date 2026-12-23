resource "aws_secretsmanager_secret" "app" {
  name                    = "${var.project_name}/app-secrets"
  recovery_window_in_days = 0
  tags                    = { Name = "${var.project_name}-app-secrets" }
}