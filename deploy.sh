#!/bin/bash
aws s3 sync . s3://manuganu --exclude ".git/*" --exclude "deploy.sh"
aws cloudfront create-invalidation --distribution-id EFYPG0WJRFFJM --paths "/*"