#!/bin/bash

while [[ "$#" -gt 0 ]]; do  
    case $1 in
        --region) region="$2"; shift ;;   
    	--githubrepo) githubrepo="$2"; shift ;;
    	--tf_action) tf_action="$2"; shift ;;
    	--tf_var_bucket) tf_var_bucket="$2"; shift ;;
    	--tf_var_compartment_id) tf_var_compartment_id="$2"; shift ;;
    	--tf_var_key) tf_var_key="$2"; shift ;;
    	--tf_var_namespace) tf_var_namespace="$2"; shift ;;
        --client_id) client_id="$2"; shift ;;
        --client_secret) client_secret="$2"; shift ;;
        --domain_base_url) domain_base_url="$2"; shift ;;
        --oci_tenancy) oci_tenancy="$2"; shift ;;
        --user_ocid) user_ocid="$2"; shift ;;

        *) echo "Unknown parameter passed: $1"; exit 1 ;;
    esac
    shift
done

echo "export VARS"

export GITHUBREPO=$githubrepo
export TF_ACTION=$tf_action
export TF_VAR_BUCKET=$tf_var_bucket
export TF_VAR_COMPARTMENT_OCID=$tf_var_compartment_id
export TF_VAR_KEY=$tf_var_key
export TF_VAR_NAMESPACE=$tf_var_namespace
export TF_VAR_REGION=$region

env | grep TF_

echo "Set GH secrets"

gh secret set CLIENT_ID --repo "$GITHUBREPO" --body "$client_id"
gh secret set CLIENT_SECRET --repo "$GITHUBREPO" --body "$client_secret"
gh secret set DOMAIN_BASE_URL --repo "$GITHUBREPO" --body "$domain_base_url"
gh secret set OCI_REGION --repo "$GITHUBREPO" --body "$region"
gh secret set OCI_TENANCY --repo "$GITHUBREPO" --body "$oci_tenancy"
gh secret set USER_OCID --repo "$GITHUBREPO" --body "$user_ocid"

echo "set GH VARS"

gh variable set TF_VAR_KEY --repo "$GITHUBREPO" --body "$TF_VAR_KEY"
gh variable set TF_VAR_BUCKET --repo "$GITHUBREPO" --body "$TF_VAR_BUCKET"
gh variable set TF_VAR_COMPARTMENT_OCID --repo "$GITHUBREPO" --body "$TF_VAR_COMPARTMENT_OCID"
gh variable set TF_VAR_NAMESPACE --repo "$GITHUBREPO" --body "$TF_VAR_NAMESPACE"
gh variable set TF_VAR_REGION --repo "$GITHUBREPO" --body "$TF_VAR_REGION"
gh variable set TF_ACTION --repo "$GITHUBREPO" --body "$TF_ACTION"

gh variable list --repo "$GITHUBREPO"
