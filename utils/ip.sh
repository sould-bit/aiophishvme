dates_ip(){
        if [[ -f infoip ]];then
                rm infoip
        fi

        ipfind=$(curl -s -L "http://ip-api.com/json/$ip" --user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.31 (KHTML, like Gecko) Chrome/26.0.1410.63 Safari/537.31" > infoip)
        query=$(grep -o '"query":.*' infoip | cut -d '"' -f4)

        if [[ $query == "" ]]; then
                echo -e "$v[*]$b Hostname:$b Unknown"
        else
                echo -e "$v[*]$b Hostname:$b" $query
        fi

        country=$(grep -o '"country":.*' infoip | cut -d '"' -f4)

        if [[ $country == "" ]]; then
                echo -e "$v[*]$b Country:$b Unknown"
        else
                echo -e "$v[*]$b Country:$b" $country
        fi

        cc=$(grep -o '"countryCode":.*' infoip | cut -d '"' -f4)

        if [[ $cc == "" ]];then
                echo -e "$v[*]$b Country Code:$b Unknown"
        else
                echo -e "$v[*]$b Country Code:$b" $cc
        fi


        rn=$(grep -o '"regionName":.*' infoip | cut -d '"' -f4)

        if [[ $rn == "" ]];then
                echo -e "$v[*]$b Region:$b Unknown"
        else
                echo -e "$v[*]$b Region:$b" $rn
        fi

        city=$(grep -o '"city":.*' infoip | cut -d '"' -f4)

        if [[ $city == "" ]];then
                echo -e "$v[*]$b City:$b Unknown"
        else
                echo -e "$v[*]$b City:$b" $city
        fi

        zip=$(grep -o '"zip":.*' infoip | cut -d '"' -f4)

        if [[ $zip == "" ]];then
                echo -e "$v[*]$b zip:$b Unknown"
        else
                echo -e "$v[*]$b zip:$b" $zip
        fi

        tz=$(grep -o '"timezone":.*' infoip | cut -d '"' -f4)

        if [[ $tz == "" ]];then
                echo -e "$v[*]$b Time Zone:$b Unknown"
        else
                echo -e "$v[*]$b Time Zone:$b" $tz
        fi

        isp=$(grep -o '"isp".*' infoip | cut -d '"' -f4)

        if [[ $isp == "" ]];then
                echo -e "$v[*]$b ISP:$b Unknown"
        else
                echo -e "$v[*]$b ISP:$b" $isp
        fi

        org=$(grep -o '"org":.*' infoip | cut -d '"' -f4)

        if [[ $org == "" ]];then
                echo -e "$v[*]$b org:$b Unknown"
        else
                echo -e "$v[*]$b org:$b" $org
        fi

        as=$(grep -o '"as":.*' infoip | cut -d '"' -f4)

        if [[ $as == "" ]];then
                echo -e "$v[*]$b AS:$b Unknown"
        else
                echo -e "$v[*]$b AS:$b" $as
        fi

        lan=$(grep -o '"lat":.*' infoip | cut -d '"' -f3 | cut -d ':' -f2 | cut -d ',' -f1)
        lon=$(grep -o '"lon":.*' infoip | cut -d '"' -f3 | cut -d ':' -f2 | cut -d ',' -f1)

        if [[ $lan == "" || $lon == "" ]];then
                echo -e "$v[*]$b Google Maps:$b Unknown"
        else
                link_maps="https://www.google.com/maps/place/$lan,$lon"
                echo -e "$v[*]$b Google Maps:$b" $link_maps
        fi

        # Detect connection type (Mobile Data vs WiFi)
        # Try to read user agent from foundip.txt if available
        if [[ -f foundip.txt ]]; then
                agent_from_file=$(grep 'User-Agent:' foundip.txt | cut -d ':' -f2- | sed 's/^ *//')
                if [[ -n "$agent_from_file" ]]; then
                        agent="$agent_from_file"
                fi
        fi

        if [[ -n "$agent" ]]; then
                # Check if user agent contains mobile indicators
                if [[ $agent =~ "Mobile" ]] || [[ $agent =~ "Android" ]] || [[ $agent =~ "iPhone" ]] || [[ $agent =~ "iPad" ]] || [[ $agent =~ "Windows Phone" ]] || [[ $agent =~ "BlackBerry" ]]; then
                        # Check for mobile carrier indicators in ISP/Organization
                        if [[ $isp =~ "Claro" ]] || [[ $isp =~ "Movistar" ]] || [[ $isp =~ "Tigo" ]] || [[ $isp =~ "Avantel" ]] || [[ $isp =~ "ETB" ]] || [[ $isp =~ "Virgin Mobile" ]] || [[ $isp =~ "Comcel" ]] || [[ $org =~ "Claro" ]] || [[ $org =~ "Movistar" ]] || [[ $org =~ "Tigo" ]] || [[ $org =~ "Avantel" ]] || [[ $org =~ "ETB" ]] || [[ $org =~ "Virgin Mobile" ]] || [[ $org =~ "Comcel" ]]; then
                                echo -e "$v[*]$b Tipo de Conexión:$b 📱 Datos Móviles ($isp)"
                        elif [[ $isp =~ "T-Mobile" ]] || [[ $isp =~ "Verizon" ]] || [[ $isp =~ "AT&T" ]] || [[ $isp =~ "Sprint" ]] || [[ $isp =~ "Vodafone" ]] || [[ $isp =~ "Orange" ]] || [[ $isp =~ "Telefónica" ]] || [[ $org =~ "T-Mobile" ]] || [[ $org =~ "Verizon" ]] || [[ $org =~ "AT&T" ]] || [[ $org =~ "Sprint" ]] || [[ $org =~ "Vodafone" ]] || [[ $org =~ "Orange" ]] || [[ $org =~ "Telefónica" ]]; then
                                echo -e "$v[*]$b Tipo de Conexión:$b 📱 Datos Móviles ($isp)"
                        else
                                # Mobile device but unclear if data or wifi
                                echo -e "$v[*]$b Tipo de Conexión:$b 📱 Dispositivo Móvil (Datos/WiFi)"
                        fi
                else
                        # Desktop/laptop device - likely WiFi or Ethernet
                        echo -e "$v[*]$b Tipo de Conexión:$b 💻 WiFi/Ethernet"
                fi
        else
                echo -e "$v[*]$b Tipo de Conexión:$b ❓ No disponible"
        fi

        rm infoip
}