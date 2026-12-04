#!/bin/sh
psql -h 127.0.0.1 -U postgres -d demo -tAc 'SELECT count(*) FROM widgets'
