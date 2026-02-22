import requests
import json
import datetime

# Endpoint: /get-stream-data/user (No deviceId required)
url = "https://api.protonestconnect.co/api/v1/user/get-stream-data/user"
token = "eyJhbGciOiJIUzI1NiJ9.eyJqdGkiOiIyYmY1ZmQ3ZC00MWIxLTRkNzUtYTQxMy1jZTExZTdmYTY2YTciLCJzdWIiOiJiZXR0ZXJmaXRzc3RhZmZAZ21haWwuY29tIiwiZW1haWwiOiJiZXR0ZXJmaXRzc3RhZmZAZ21haWwuY29tIiwiaWF0IjoxNzcxMzAyMTA2LCJsb2dpblR5cGUiOiJleHRlcm5hbCIsImV4cCI6MTc3MTM5MjEwNn0.-LBxAzEBoCBFsclqb7Xt1HWpog-bpe0iu_MqgmIXrmY"

# Time range: Last 24 hours
now = datetime.datetime.utcnow()
start_time = (now - datetime.timedelta(hours=24)).strftime("%Y-%m-%dT%H:%M:%SZ")
end_time = now.strftime("%Y-%m-%dT%H:%M:%SZ")

body = {
    "startTime": start_time,
    "endTime": end_time,
    "pagination": "0",
    "pageSize": "5"
}

# User says Bearer token works in Postman
headers = {
    "Content-Type": "application/json",
    "Authorization": f"Bearer {token}"
}

print(f"POST {url}")
# Mask token for logs
print(f"Headers: {json.dumps({**headers, 'Authorization': 'Bearer ' + token[:10] + '...'})}")
print(f"Body: {json.dumps(body)}")

try:
    response = requests.post(url, json=body, headers=headers)
    print(f"Status: {response.status_code}")
    print(f"Response: {response.text}")
except Exception as e:
    print(f"Error: {e}")
