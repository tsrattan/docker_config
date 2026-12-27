#!/bin/bash
/bin/date >> /downloads/complete/torrent.log
transmission-remote -l | awk '$2 == "100%"  ' | awk '{print $9, $10, $11, $12}' >> /downloads/complete/torrent.log
echo ------------------------------- >> /downloads/complete/torrent.log
sleep 120

SERVER="9091 --auth transmission:transmission"

TORRENTLIST=`transmission-remote $SERVER --list | grep  100%`

/usr/bin/transmission-remote $SERVER --list

for TORRENTID in $TORRENTLIST

do

/usr/bin/transmission-remote $SERVER --torrent $TORRENTID --remove


done


