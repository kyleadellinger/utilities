#!/usr/bin/env bash

# *~ First Draft Script: ~*
# This script installs:
# - `uv` (python/dep/venv management tool),
# - system packages that are expected to be present by third-party python libraries,
# and then initializes a virtual environment, and installs said third-party python libraries.
#
# This script is intended to configure WSL for use with Ansible.
# This script assumes the host it runs on is Ubuntu.

# Install UV for python and python dep management.
function install-uv() {
    curl -LsSf https://astral.sh/uv/install.sh | sh
}

# System packages
function install-prereq-packages() {
    sudo apt-get update \
        && sudo apt-get install \
        --quiet \
            --assume-yes \
            krb5-user \
            build-essential \
            libssl-dev \
            gcc \
            python3-dev \
            libkrb5-dev \
            clang \
        liblzma-dev
    echo ''
    echo 'INFO: Installed prerequisite packages complete'
    echo ''
}

PROJECT_NAME=ansible9
USE_PYTHON_VERSION=3.11.18

function uv-init() {
    uv init \
        --no-readme \
        --name="${PROJECT_NAME}" \
        --python="${USE_PYTHON_VERSION}" \
        --no-workspace \
        --vcs=none \
        --no-package \
        "${PROJECT_NAME}"
    rm "${PROJECT_NAME}/main.py"
}

#install-uv
# export PATH="$PATH:${HOME}/.local/bin/uv"
# NOTE PATH^^
#
#install-prereq-packages

uv-init
# this piece should be handled by the resulting `uv.lock` and `pyproject.toml` files:
#uv add --requirements=../ansible9-reqs.copy.txt

# deps below are the contents of /web-ops/configuration-management/requirements.ansible9.txt:
# this fails during install, but works when added later (?): "ansible-lint==24.9.2",
cat <<EOF > "${PROJECT_NAME}/pyproject.toml"
[project]
name = "ansible9"
version = "0.1.0"
requires-python = ">=3.11.18"
dependencies = [
    "adal==1.2.7",
    "ansible==9.12.0",
    "ansible-compat==24.9.1",
    "ansible-core==2.16.18",
    "anyio==4.2.0",
    "applicationinsights==0.11.10",
    "ara==1.7.0",
    "argcomplete==3.1.6",
    "asn1crypto==1.5.1",
    "attrs==23.1.0",
    "autopage==0.5.2",
    "azure-cli-core==2.55.0",
    "azure-cli-telemetry==1.1.0",
    "azure-common==1.1.28",
    "azure-containerregistry==1.2.0",
    "azure-core==1.29.6",
    "azure-graphrbac==0.61.1",
    "azure-identity==1.14.1",
    "azure-keyvault==4.2.0",
    "azure-keyvault-certificates==4.7.0",
    "azure-keyvault-keys==4.8.0",
    "azure-keyvault-secrets==4.7.0",
    "azure-mgmt-apimanagement==4.0.0",
    "azure-mgmt-authorization==4.0.0",
    "azure-mgmt-automation==1.0.0",
    "azure-mgmt-batch==17.2.0",
    "azure-mgmt-cdn==13.0.0",
    "azure-mgmt-compute==30.4.0",
    "azure-mgmt-containerinstance==10.1.0",
    "azure-mgmt-containerregistry==10.3.0",
    "azure-mgmt-containerservice==28.0.0",
    "azure-mgmt-core==1.4.0",
    "azure-mgmt-cosmosdb==9.4.0",
    "azure-mgmt-datafactory==4.0.0",
    "azure-mgmt-datalake-nspkg==3.0.1",
    "azure-mgmt-datalake-store==0.5.0",
    "azure-mgmt-devtestlabs==9.0.0",
    "azure-mgmt-dns==8.1.0",
    "azure-mgmt-eventhub==11.0.0",
    "azure-mgmt-hdinsight==9.0.0",
    "azure-mgmt-iothub==3.0.0",
    "azure-mgmt-keyvault==10.3.0",
    "azure-mgmt-loganalytics==12.0.0",
    "azure-mgmt-managedservices==6.0.0",
    "azure-mgmt-managementgroups==1.0.0",
    "azure-mgmt-marketplaceordering==1.1.0",
    "azure-mgmt-monitor==6.0.2",
    "azure-mgmt-network==25.2.0",
    "azure-mgmt-notificationhubs==8.0.0",
    "azure-mgmt-nspkg==3.0.2",
    "azure-mgmt-privatedns==1.1.0",
    "azure-mgmt-rdbms==10.1.0",
    "azure-mgmt-recoveryservices==2.5.0",
    "azure-mgmt-recoveryservicesbackup==3.0.0",
    "azure-mgmt-redis==14.3.0",
    "azure-mgmt-resource==23.0.1",
    "azure-mgmt-search==9.1.0",
    "azure-mgmt-servicebus==8.2.0",
    "azure-mgmt-sql==3.0.1",
    "azure-mgmt-storage==21.1.0",
    "azure-mgmt-trafficmanager==1.1.0",
    "azure-mgmt-web==7.2.0",
    "azure-nspkg==3.0.2",
    "azure-storage-blob==12.19.0",
    "bcrypt==4.1.2",
    "boto==2.49.0",
    "boto3==1.34.9",
    "botocore==1.34.9",
    "certifi==2023.11.17",
    "cffi==1.16.0",
    "chardet==5.2.0",
    "charset-normalizer==3.3.2",
    "cliff==4.4.0",
    "cmd2==2.4.3",
    "cryptography==41.0.7",
    "decorator==5.1.1",
    "distro==1.9.0",
    "dnspython==2.4.2",
    "future==0.18.3",
    "gssapi==1.8.3",
    "humanfriendly==10.0",
    "hvac==2.0.0",
    "idna==3.6",
    "importlib-metadata==7.0.1",
    "ipaddress==1.0.23",
    "isodate==0.6.1",
    "jinja2==3.1.2",
    "jmespath==1.0.1",
    "knack==0.11.0",
    "krb5==0.5.1",
    "kubernetes<29",
    "lxml==4.9.4",
    "markupsafe==2.1.3",
    "mitogen==0.3.18",
    "msal==1.24.0b2",
    "msal-extensions==1.0.0",
    "msrest==0.7.1",
    "msrestazure==0.6.4",
    "netaddr==0.9.0",
    "ntlm-auth==1.5.0",
    "oauthlib==3.2.2",
    "omsdk==1.2.509",
    "packaging==23.2",
    "paramiko==3.4.0",
    "passlib==1.7.4",
    "pbr==6.0.0",
    "pika==1.3.2",
    "pkginfo==1.9.6",
    "ply==3.11",
    "portalocker==2.8.2",
    "prettytable==3.9.0",
    "psutil==5.9.7",
    "pulp-glue==0.37.0",
    "pyasn1==0.5.1",
    "pycdlib==1.14.0",
    "pycparser==2.21",
    "pycryptodomex==3.20.0",
    "pygments==2.17.2",
    "pyhcl==0.4.5",
    "pyjwt==2.8.0",
    "pykerberos==1.2.4",
    "pynacl==1.5.0",
    "pynetbox==7.5.0",
    "pyopenssl==23.3.0",
    "pyparsing==3.1.1",
    "pyperclip==1.8.2",
    "pypsrp==0.8.1",
    "pysmi==0.3.4",
    "pysnmp==4.4.12",
    "pysnmp-mibs==0.1.6",
    "pysocks==1.7.1",
    "pysphere==0.1.7",
    "pyspnego==0.10.2",
    "python-dateutil==2.8.2",
    "python-gitlab==8.0.0",
    "pyvim==3.0.3",
    "pyvmomi==8.0.2.0.1",
    "pywinrm==0.4.3",
    "pyyaml==6.0.1",
    "requests==2.32.5",
    "requests-kerberos==0.14.0",
    "requests-ntlm==1.2.0",
    "requests-oauthlib==1.3.1",
    "requests-toolbelt==1.0.0",
    "resolvelib==0.8.1",
    "ruamel-yaml==0.18.5",
    "ruamel-yaml-clib==0.2.8",
    "s3transfer==0.10.0",
    "selinux==0.2.1",
    "six==1.16.0",
    "sniffio==1.3.0",
    "stevedore==5.1.0",
    "tabulate==0.9.0",
    "typing-extensions==4.9.0",
    "urllib3==2.0.7",
    "vmware-vcenter==8.0.3",
    "wcwidth==0.2.12",
    "xmltodict==0.13.0",
    "zipp==3.17.0",
]
EOF

uv sync --directory="${PROJECT_NAME}"

