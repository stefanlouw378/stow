i=$(xinput list-props 16 | grep 'Device Enabled' | tr -d ' ' | cut -f 3)
xinput set-prop 16 150 $((! $i))
