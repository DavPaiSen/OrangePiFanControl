Binary fan control designed for orangePi 4 pro single board computers.

This service was heavily inspired by [this GitHub repository](https://github.com/jamsinclair/opifancontrol/tree/main), which is much more refined and may be better suited for your specific application.

The temperature controls are in the opFanControl.sh file. To adjust the fan activation and deactivation temperature, modify the TEMPALTA (hiTemp) and TEMPMEDIA (mediumTemp), respectively (temperature in Celsius followed by three zeros).

The temperature readings are done by only one sensor. A faulty one can cause this service to stop working correctly.