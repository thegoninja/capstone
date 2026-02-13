def handler(event, context):
    for r in event['Records']:
        print(f"Image received: {r['s3']['object']['key']}")
        aws dynamodb create-table \
          --table-name bedrock-tf-lock \
          --attribute-definitions AttributeName=LockID,AttributeType=S \
          --key-schema AttributeName=LockID,KeyType=HASH \
          --billing-mode PAY_PER_REQUEST \
          --region us-east-1