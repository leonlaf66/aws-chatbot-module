variable "common_tags" {
  description = "A map of common tags to apply to all resources."
  type        = map(string)
  default     = {}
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
