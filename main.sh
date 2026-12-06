TEMPALTA=7000 #70 graus
TEMPMEDIA=5500 #55 graus

while true; do
    temperatura=$(cat /sys/class/thermal/thermal_zone0/temp)
    if [ "$temperatura" -ge 80 ]; then
        echo "acionando fans"
        while [ "$temperatura" -ge 60 ]; do
            temperatura=$(cat /sys/class/thermal/thermal_zone0/temp)
            sleep 1
        done
        echo "desligando fans"
    
    else
        echo "fan desligado"   
    fi
    sleep 5
done