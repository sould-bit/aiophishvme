#!/bin/bash

# Test script for improved geolocation functionality
# This script tests the enhanced dates_ip function

echo "=== Prueba de Geolocalización Mejorada ==="
echo

# Colors for output
v="\e[1;92m"
a="\e[1;93m"
b="\e[1;39m"
r="\e[1;91m"

# Test IPs from different regions
test_ips=("8.8.8.8" "1.1.1.1" "208.67.222.222" "8.8.4.4")

for ip in "${test_ips[@]}"; do
    echo -e "$a[*]$b Probando IP: $ip"
    echo -e "$a[*]$b ==============================="

    # Source the ip.sh file to get the dates_ip function
    source utils/ip.sh

    # Set the IP variable and call the function
    export ip="$ip"
    dates_ip

    echo -e "$a[*]$b ==============================="
    echo
    sleep 2
done

echo -e "$v[*]$b Pruebas completadas!"
echo -e "$v[*]$b Las mejoras implementadas incluyen:"
echo -e "$v[*]$b - Servicio primario: ipinfo.io (más preciso)"
echo -e "$v[*]$b - Respaldo 1: ip-api.com"
echo -e "$v[*]$b - Respaldo 2: ipstack.com"
echo -e "$v[*]$b - Indicadores de precisión de ubicación"
echo -e "$v[*]$b - Mejor manejo de errores"