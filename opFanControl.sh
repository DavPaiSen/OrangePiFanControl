TEMPALTA=70000 #70 graus
TEMPMEDIA=55000 #55 graus

while true; do
    temperatura=$(cat /sys/class/thermal/thermal_zone0/temp)
    if [ "$temperatura" -ge $TEMPALTA ]; then
        echo "acionando fans"
        while [ "$temperatura" -ge $TEMPMEDIA ]; do
            temperatura=$(cat /sys/class/thermal/thermal_zone0/temp)
	        echo "temperatura ainda esta alta!"
	        echo "$temperatura"
            sleep 1
        done
        echo "desligando fans"
    
    else
        echo "fan desligado"   
    fi
    sleep 5
done
