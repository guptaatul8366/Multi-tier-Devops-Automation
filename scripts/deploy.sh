#!/bin/bash

echo "===== AUTO DEPLOY STARTED ====="

cd /vagrant/docker || exit 1

docker-compose up -d --build

echo "===== AUTO DEPLOY COMPLETED ====="
