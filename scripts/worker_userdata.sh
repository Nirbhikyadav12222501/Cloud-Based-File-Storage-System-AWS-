#!/bin/bash
# Basic userdata for worker instances - install python and aws cli, create /opt/worker folder
yum update -y
yum install -y python3
pip3 install awscli
mkdir -p /opt/worker
# Here you can add commands to run worker process (poll SQS, process S3 objects etc)
