## Demo on how to use OCI Token exchange from Github Action

The code demonstrate how to use Token exchange from Github Actions.
The Github Action as it is it will require manual run of the workflow but this is only for demo as it can be easily changed

## Prerequisites

- Some OCI resources must exists to be able to exchange token and impersonate user
- To see how to create these resources please see this [repo](https://github.com/franciscvass/oci-token-exchange-resources)
- The script within this repo runs bash/shell commands. Ideally use an Unix environment
- The terraform code will store the statefile in a bucket in tenancy. This bucket must exists.
- Python3 and OCI CLI must be installed
- To automatically inject Secrets into Github repo you need to have Github CLI installed

## procedure to setup the secrets and variables automatically - if you have github cli installed

1. If you install [github cli](https://cli.github.com) and you setup the authentication to you Github repo then it becomes easy to setup the github secrets and github vars by running the script _github_set_var_secrets.sh_ as it shows below.  

2. After you have pushed this repo into your own repo 

- go to _script_ folder
- check if you are authenticated to your github account
```
  oci> gh auth status
  github.com
  ✓ Logged in to github.com account .... (keyring)
  - Active account: true
  - Git operations protocol: https
  - Token: pix_************************************
  - Token scopes: 'gist', 'read:org', 'repo'
```

- if you are indeed authenticated then you can run the below after you are sure you filled all these parameters
- you may copy the below and update the values of arguments

```
./github_set_var_secrets.sh \
--region eu-frankfurt-1 \
--githubrepo franciscvass/demo_token_exchange1 \
--tf_action apply \
--tf_var_bucket tf_bucket \
--tf_var_compartment_id ocid1.compartment..... \
--tf_var_key demo_token_exchange.tfstate \
--tf_var_namespace fgr7.... \
--client_id 776.... \
--client_secret idcs..... \
--domain_base_url "https://idcs-......xx.identity.oraclecloud.com" \
--oci_tenancy ocid1.tenancy.oc1..... \
--user_ocid ocid1.user.oc1......
```
- the arguments are described here

**region**
The region where you deploy the resources

**githubrepo**
"github repo owner"/"GH repo name"

**tf_action**
Usually this is __apply__. Use __destroy__ to destroy the resources

**tf_var_bucket**
the name of an __existing__ bucket where will store the statefile

**tf_var_compartment_id**
The ocid of comp where will create the resources

**tf_var_key**
the name of the terraform state file

**tf_var_namespace**
the Namespace of your Tenant

**clien_id**
The Client ID. You get this from your Integrated App/Oauth config

**client_secret**
The Client secret. You get this from your Integrated App/Oauth config

**domain_base_url**
This is the Domain URL from your Domain but remove the **:443** at the end

**oci_tenancy**
Your tenancy ocid

**user_ocid**
the Service user ocid that will impersonate the github repo owner


3. Running the above should create and set Variables and Secrets in your Github repo

4. Run the Action from your github repo 

## procedure to setup the secrets and vars manually - if you do not have github cli installed

- If you don't have the github istalled or you are not authenticated to Github you must set the Vars ans Secrets manually

1. Set GH secrets

CLIENT_ID

CLIENT_SECRET 

DOMAIN_BASE_URL

OCI_REGION

OCI_TENANCY

USER_OCID

2. set GH VARS

TF_VAR_KEY 

TF_VAR_BUCKET

TF_VAR_COMPARTMENT_OCID

TF_VAR_NAMESPACE

TF_VAR_REGION

TF_ACTION


4. Run the Action from your github repo


