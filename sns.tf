resource "aws_sns_topic" "this" {
  name = "${var.app_name}-slack-topic"
  tags = var.common_tags
}
