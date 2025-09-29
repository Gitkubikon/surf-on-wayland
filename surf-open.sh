#!/bin/sh
#
# See the LICENSE file for copyright and license details. 
#

uri=""

if [ "$#" -gt 0 ];
then
	uri="$1"
fi

if [ -n "$uri" ]; then
	dbus-send --session --dest=org.suckless.Surf /org/suckless/Surf org.suckless.Surf.OpenUri string:"$uri" 2>/dev/null
	if [ $? -ne 0 ]; then
		surf "$uri" &
	fi
else
	surf &
fi

