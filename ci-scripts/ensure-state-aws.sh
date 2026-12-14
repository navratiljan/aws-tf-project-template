#!/bin/bash
set -euo pipefail  # Exit script on stderr, unassigned variables, or pipe fails. Add -x for full execution trace.


ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"

while getopts "n:" opt; do
    case $opt in
        n) NAME=$OPTARG ;;
        *) echo "Invalid option: -$opt" && exit 1 ;;
    esac
done

if [[ -z $NAME ]]; then 
    printf "You need to provide a name variable using a flag -n <name>" && exit 1
fi

BUCKET="${NAME}-s3-tfstate"

if aws s3api list-buckets | grep -oq $BUCKET; then
    printf "S3 bucket already created\n"
else
    #Create s3 bucket
    aws s3api create-bucket \
        --region "${AWS_REGION}" \
        --bucket "$BUCKET" \
        --create-bucket-configuration LocationConstraint=${AWS_REGION} \
        --acl private

    #Configure bucket to block public access  
    aws s3api put-public-access-block \
        --bucket "$BUCKET" \
        --public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

    #Deny insecure S3 requests
    aws s3api put-bucket-policy \
        --bucket "$BUCKET" \
        --policy "{
        \"Version\": \"2012-10-17\",
        \"Statement\": [
            {
                \"Effect\": \"Deny\",
                \"Principal\": \"*\",
                \"Action\": \"s3:*\",
                \"Resource\": [
                    \"arn:aws:s3:::$BUCKET\",
                    \"arn:aws:s3:::$BUCKET/*\"
                ],
                \"Condition\": {
                    \"Bool\": {
                        \"aws:SecureTransport\": \"false\"
                    }
                }
            }
        ]
    }"

    aws s3api put-bucket-versioning \
        --bucket "$BUCKET" \
        --versioning-configuration Status=Enabled
fi

cat <<EOF > ./local-backend.tf
terraform {
    backend "s3" {
        bucket         = "${BUCKET}"
        key            = "${NAME}.tfstate"
        region         = "${AWS_REGION}"
        use_lockfile = true
    }
}
EOF