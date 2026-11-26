# SNS topic for notifications and this is to alert you on what's happening with your autoscaling group and other resources. You can subscribe to this topic using your email address.
resource "aws_sns_topic" "user_updates" {
  name = "${var.project_name}-${var.environment}-sns-topic"
}

#Email subscription to the SNS topic for user updates
resource "aws_sns_topic_subscription" "user_updates_email" {
  topic_arn = aws_sns_topic.user_updates.arn
  protocol  = "email"
  endpoint  = var.operator_email
}