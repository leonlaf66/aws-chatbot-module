resource "aws_chatbot_slack_channel_configuration" "alarms_channel" {
  configuration_name = "${var.app_name}-slack-config"
  iam_role_arn       = aws_iam_role.chatbot_role.arn
  slack_channel_id   = var.slack_channel_id
  slack_team_id      = var.slack_team_id
  sns_topic_arns     = [aws_sns_topic.this.arn]
  tags               = var.common_tags
}
