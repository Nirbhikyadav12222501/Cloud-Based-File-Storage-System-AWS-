import os
import json
import boto3

s3 = boto3.client("s3")
BUCKET = os.environ.get("BUCKET")

def _response(status_code, body):
    return {
        "statusCode": status_code,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(body)
    }

def lambda_handler(event, context):
    """
    Minimal Lambda to return pre-signed URLs for PUT (upload) and GET (download).
    Expected POST body JSON:
      { "action": "put" | "get", "key": "path/filename.ext", "expires": 3600 (optional) }
    """

    try:
        body = {}
        if event.get("body"):
            body = json.loads(event["body"])
    except Exception:
        return _response(400, {"error": "invalid JSON body"})

    action = body.get("action")
    key = body.get("key")
    expires = int(body.get("expires", 3600))

    if not action or not key:
        return _response(400, {"error": "both 'action' and 'key' are required"})

    try:
        if action == "put":
            url = s3.generate_presigned_url(
                "put_object",
                Params={"Bucket": BUCKET, "Key": key},
                ExpiresIn=expires
            )
            return _response(200, {"url": url})

        elif action == "get":
            url = s3.generate_presigned_url(
                "get_object",
                Params={"Bucket": BUCKET, "Key": key},
                ExpiresIn=expires
            )
            return _response(200, {"url": url})

        else:
            return _response(400, {"error": "invalid action; use 'put' or 'get'"})
    except Exception as e:
        return _response(500, {"error": str(e)})
