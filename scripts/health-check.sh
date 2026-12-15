#!/bin/bash

if ! curl -sf http://localhost:8080/actuator/health > /dev/null; then echo "$(date): DOWN -restarting " >> health.log
docker restart actuator-app
else
	echo "$(date): UP" >> health.log
fi

