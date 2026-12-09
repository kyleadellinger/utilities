#!/usr/bin/env bash

# string manipulation examples using brace expansion in bash

# starter example var:
customer_subnet_name='Acme Inc Subnet 10.11.12.13/24'
echo "$customer_subnet_name"
# Acme Inc Subnet 10.11.12.13/24

customer_name=${customer_subnet_name%Subnet*} # trim from 'subnet' to end
echo "$customer_name"
# Acme Inc 

subnet=${customer_subnet_name##* }             # remove leading 'space*'
echo "$subnet"
# 10.11.12.13/24

ipa=${subnet%/*}                              # remove trailing '/*'
echo "$ipa"
# 10.11.12.13

cidr=${subnet#*/}                             # remove up to '/*'
echo "$cidr"
# 24

fw_object_name=${customer_subnet_name// /_}   # replace space with '_'
echo "$fw_object_name"
# Acme_Inc_Subnet_10.11.12.13/24

fw_object_name=${fw_object_name////-}         # replace '/' with '-'
echo "$fw_object_name"
# Acme_Inc_Subnet_10.11.12.13-24

fw_object_name=${fw_object_name,,}            # lowercase
echo "$fw_object_name"
# acme_inc_subnet_10.11.12.13-24

