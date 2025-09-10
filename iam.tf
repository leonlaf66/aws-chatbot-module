resource "aws_iam_role" "chatbot_role" {
  name = "${var.app_name}-chatbot-slack-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole",
      Effect    = "Allow",
      Principal = {
        Service = "chatbot.amazonaws.com"
      }
    }]
  })
  tags = var.common_tags
}

data "aws_iam_policy_document" "chatbot_policy" {
  statement {
    effect = "Allow"
    actions = [
      "cloudwatch:DescribeAlarms",
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "chatbot_custom_policy" {
  name   = "chatbot-cloudwatch-access-policy"
  role   = aws_iam_role.chatbot_role.id
  policy = data.aws_iam_policy_document.chatbot_policy.json
}
