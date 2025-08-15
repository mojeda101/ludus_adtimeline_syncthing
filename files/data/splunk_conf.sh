#!/usr/bin/bash

/opt/splunk/bin/splunk search 'index=_internal | fields _time | head 1 ' -auth "admin:$SPLUNK_PASSWORD"
/opt/splunk/bin/splunk add index threathuntad
cp /inputs.conf /opt/splunk/etc/system/local
/opt/splunk/bin/splunk restart
