#!/bin/sh

if [ -n "$REDIS_PASSWORD" ]; then
    redis-cli -a "$REDIS_PASSWORD" --no-auth-warning ping
else
    redis-cli ping
fi
