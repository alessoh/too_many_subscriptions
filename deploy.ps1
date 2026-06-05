# Deploy to Google Cloud Run
# Ensure you are logged into gcloud (`gcloud auth login`) and have a project selected (`gcloud config set project [YOUR_PROJECT_ID]`).

gcloud run deploy tally-app `
  --source . `
  --region us-central1 `
  --allow-unauthenticated
