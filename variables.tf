variable "common_tags" {
  description = "Description of resources."
  type        = object ({
    BusinessUnit = string
    Component    = string
    Env          = string
    Project      = string
    Team         = string
  })
}

variable "slack_team_id" {
  description = "The Slack Workspace ID from the AWS Chatbot console."
  type        = string
}

variable "slack_channel_id" {
  description = "The ID of the Slack channel to send notifications to."
  type        = string
}

variable "app_name" {
  description = "The name of your application"
  type        = string
}
