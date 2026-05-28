#!/bin/bash
TIMESTAMP=$(date +%F)
SOURCE="/var/www/html"
DEST="/backup/website-$TIMESTAMP.tar.gz"
tar -czvf $DEST $SOURCE
echo "Backup completed on $TIMESTAMP"
>> /backup/bacup.log
