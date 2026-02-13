# ---------- S3 BUCKET ----------

resource "aws_s3_bucket" "assets" {
  bucket = "bedrock-assets-${var.student_id}"

  tags = {
    Project = "barakat-2025-capstone"
  }
}

# ---------- Lambda IAM ROLE ----------

resource "aws_iam_role" "lambda_role" {
  name = "bedrock-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = { Project = "barakat-2025-capstone" }
}

# ---------- Lambda IAM POLICY ----------
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# ---------- Lambda FUNCTION ----------
resource "aws_lambda_function" "processor" {
  function_name = "bedrock-asset-processor"
  filename      = "../lambda/lambda.zip"
  handler       = "handler.handler"
  runtime       = "python3.11"
  role          = aws_iam_role.lambda_role.arn

  tags = { Project = "barakat-2025-capstone" }
}

# ---------- s3 to invoke Lambda PERMISSION ----------
resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.processor.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.assets.arn
}

# ---------- s3 to trigger Lambda ----------
resource "aws_s3_bucket_notification" "trigger" {
  bucket = aws_s3_bucket.assets.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.processor.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.allow_s3]
}