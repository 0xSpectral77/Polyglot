#!/bin/bash

#Párametros
IP=$1 #Primer parámetro
THREADS=$2 #Segundo parámetro Número de procesos concurrentes

#Declaramos un array asociativo de servicios, asignamos a cada número el nombre del servicio por defecto que esperamos encontrar, entre los más comunes
declare -A SERVICIO=(
    [1]="TCPMUX"
    [5]="RJE"
    [7]="ECHO"
    [9]="DISCARD"
    [11]="SYSTAT"
    [13]="DAYTIME"
    [15]="NETSTAT"
    [17]="QOTD"
    [18]="MSP"
    [19]="CHARGEN"
    [20]="FTP-DATA"
    [21]="FTP"
    [22]="SSH"
    [23]="TELNET"
    [24]="PRIV-MAIL"
    [25]="SMTP"
    [37]="TIME"
    [42]="NAMESERVER"
    [43]="WHOIS"
    [49]="TACACS"
    [50]="RE-MAIL-CK"
    [51]="IMP-LOG"
    [53]="DNS"
    [57]="MAILQ"
    [67]="DHCP-SERVER"
    [68]="DHCP-CLIENT"
    [69]="TFTP"
    [70]="GOPHER"
    [79]="FINGER"
    [80]="HTTP"
    [81]="HTTP-ALT"
    [88]="KERBEROS"
    [95]="SUPDUP"
    [101]="HOSTNAME"
    [102]="ISO-TSAP"
    [107]="RTELNET"
    [109]="POP2"
    [110]="POP3"
    [111]="RPCBIND"
    [113]="IDENT"
    [115]="SFTP"
    [117]="UUCP-PATH"
    [119]="NNTP"
    [123]="NTP"
    [135]="MSRPC"
    [137]="NETBIOS-NS"
    [138]="NETBIOS-DGM"
    [139]="NETBIOS-SSN"
    [143]="IMAP"
    [161]="SNMP"
    [162]="SNMP-TRAP"
    [163]="CMIP"
    [164]="CMIP-MAN"
    [179]="BGP"
    [194]="IRC"
    [199]="SMUX"
    [201]="APPLE-TALK"
    [209]="QMTP"
    [210]="Z39.50"
    [213]="IPX"
    [218]="MPP"
    [220]="IMAP3"
    [389]="LDAP"
    [427]="SLP"
    [443]="HTTPS"
    [444]="SNPP"
    [445]="SMB"
    [464]="KERBEROS-PASSWD"
    [465]="SMTPS"
    [497]="DANTZ"
    [500]="ISAKMP"
    [512]="EXEC"
    [513]="LOGIN"
    [514]="SHELL"
    [515]="LPD"
    [520]="RIP"
    [521]="RIPNG"
    [540]="UUCP"
    [548]="AFP"
    [554]="RTSP"
    [563]="NNTPS"
    [587]="SMTP-SUBMISSION"
    [591]="FILEMAKER"
    [593]="HTTP-RPC-EPMAP"
    [631]="CUPS"
    [636]="LDAPS"
    [639]="MSDP"
    [646]="LDP"
    [647]="DHCP-FAILOVER"
    [648]="RRP"
    [666]="DOOM"
    [691]="MS-EXCHANGE"
    [860]="ISCSI"
    [873]="RSYNC"
    [902]="VMWARE"
    [989]="FTPS-DATA"
    [990]="FTPS"
    [993]="IMAPS"
    [995]="POP3S"
    [1080]="SOCKS"
    [1194]="OPENVPN"
    [1241]="NESSUS"
    [1311]="RXMON"
    [1337]="WASTE"
    [1433]="MSSQL"
    [1434]="MSSQL-MONITOR"
    [1494]="CITRIX"
    [1512]="WINS"
    [1521]="ORACLE"
    [1604]="CITRIX-ICA"
    [1645]="RADIUS-OLD"
    [1646]="RADIUS-ACCT-OLD"
    [1701]="L2TP"
    [1720]="H323"
    [1723]="PPTP"
    [1755]="MMS"
    [1812]="RADIUS"
    [1813]="RADIUS-ACCT"
    [1863]="MSN"
    [1900]="UPNP"
    [2000]="CISCO-SCCP"
    [2002]="GLASSFISH"
    [2049]="NFS"
    [2082]="CPANEL"
    [2083]="CPANEL-SSL"
    [2086]="WHM"
    [2087]="WHM-SSL"
    [2095]="WEBMAIL"
    [2096]="WEBMAIL-SSL"
    [2100]="AMIGA"
    [2222]="SSH-ALT"
    [2375]="DOCKER"
    [2376]="DOCKER-SSL"
    [2483]="ORACLE-SSL"
    [2484]="ORACLE-TCP"
    [2601]="ZEBRA"
    [2604]="QUAGGA"
    [3000]="DEV-WEB"
    [3001]="DEV-WEB-ALT"
    [3128]="SQUID"
    [3260]="ISCSI-TARGET"
    [3306]="MYSQL"
    [3389]="RDP"
    [3690]="SVN"
    [4000]="ICQ"
    [4040]="SPARK"
    [4444]="METASPLOIT"
    [4567]="RUBY-DEBUG"
    [4662]="EDONKEY"
    [4899]="RADMIN"
    [5000]="UPNP-ALT"
    [5001]="IPERF"
    [5060]="SIP"
    [5061]="SIP-TLS"
    [5222]="XMPP"
    [5269]="XMPP-S2S"
    [5353]="MDNS"
    [5432]="POSTGRESQL"
    [5500]="VNC-ALT"
    [5601]="KIBANA"
    [5631]="PCANYWHERE"
    [5666]="NRPE"
    [5672]="AMQP"
    [5800]="VNC-HTTP"
    [5900]="VNC"
    [5985]="WINRM"
    [5986]="WINRM-SSL"
    [6000]="X11"
    [6379]="REDIS"
    [6443]="KUBERNETES-API"
    [6514]="SYSLOG-TLS"
    [6667]="IRC-ALT"
    [7001]="WEBLOGIC"
    [7002]="WEBLOGIC-SSL"
    [7070]="REALSERVER"
    [7199]="CASSANDRA-JMX"
    [7474]="NEO4J"
    [7777]="GAME-ALT"
    [8000]="HTTP-ALT"
    [8008]="HTTP-PROXY-ALT"
    [8080]="HTTP-PROXY"
    [8081]="HTTP-ALT3"
    [8086]="INFLUXDB"
    [8088]="HADOOP"
    [8090]="HTTP-ALT4"
    [8161]="ACTIVEMQ"
    [8200]="VAULT"
    [8332]="BITCOIN-RPC"
    [8333]="BITCOIN"
    [8443]="HTTPS-ALT"
    [8500]="CONSUL"
    [8530]="DNSMASQ"
    [8600]="CONSUL-DNS"
    [8888]="HTTP-DEV"
    [9000]="SONARQUBE"
    [9042]="CASSANDRA"
    [9090]="PROMETHEUS"
    [9092]="KAFKA"
    [9100]="PRINTER"
    [9200]="ELASTICSEARCH"
    [9418]="GIT"
    [9999]="DEBUG"
    [10000]="WEBMIN"
    [11211]="MEMCACHED"
    [15672]="RABBITMQ-MGMT"
    [27017]="MONGODB"
    [27018]="MONGODB-ALT"
    [27019]="MONGODB-CONFIG"
)

function print_banner(){
    echo -e "
██████╗  █████╗ ███████╗██╗  ██╗      ███████╗ ██████╗ █████╗ ███╗   ██╗   ███████╗██╗  ██╗
██╔══██╗██╔══██╗██╔════╝██║  ██║      ██╔════╝██╔════╝██╔══██╗████╗  ██║   ██╔════╝██║  ██║
██████╔╝███████║███████╗███████║█████╗███████╗██║     ███████║██╔██╗ ██║   ███████╗███████║
██╔══██╗██╔══██║╚════██║██╔══██║╚════╝╚════██║██║     ██╔══██║██║╚██╗██║   ╚════██║██╔══██║
██████╔╝██║  ██║███████║██║  ██║      ███████║╚██████╗██║  ██║██║ ╚████║██╗███████║██║  ██║
╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝      ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝╚══════╝╚═╝  ╚═╝
                        
                        Escáner de puertos desarrollado en bash scripting
                        
                                Desarrollado por 0xSpectal77
\n"
}

#Función para detectar ctrl+c y configurar una salida
function ctrl_c(){
    echo "Saliendo...etc"
    exit 1
}

#Atrapamos la interrupción
trap ctrl_c SIGINT

#Si el número de argumentos no es 2, muestra las opciones de uso y el programa termina con código de salida 1
if [[ $# != 2 ]]; then
    echo "Uso: $0 <IP> <HILOS>"
    exit 1
fi

#Función para validar una IP, mediante una expresión regular, en formato 999.999.999.999, en un primer lugar,
#Se recoge cada octeto dentro de la IP y se lee separando por el ., si el número es menor que 0 o mayor de 255 la validación no se completa
valida_ip(){
    ip=$1

    if [[ ! $ip =~ (^[0-9]{1,3}\.)[0-9]{1,3} ]]; then
        return 1
    fi

    IFS="." read -r n1 n2 n3 n4 <<< "$ip"

    for numero in "$n1" "$n2" "$n3" "$n4"; do
        if (( numero < 0 || numero> 255 )); then
            return 1
        fi
    done
    return 0
}

#Función para validar los hilos, si no se introduce un valor número entre 1 y 500 no se valida
valida_hilos(){
    hilos=$1

    if [[ ! $hilos =~ ^[0-9]+$ ]]; then
        return 1
    fi

    if (( hilos < 1 || hilos > 500 )); then
        return 1
    fi
    return 0
}

#Función para escanear puertos
function port_scan(){
    #Se registran los argumentos pasados al script
    IP=$1
    THREADS=$2

    #Se realiza un bucle recorriendo todos los puertos entre 1 y 65535
    for i in {1..65535}; do
        #Mientras la salida del comando que comprueba el número de tareas en segundo plano sea mayor o igual que el número de hilos indicado el resto de tareas esperarán
        while (($(jobs -pr | wc -l) >= $THREADS)); do
            wait -n 2>/dev/null
        done
        #Si se puede enviar una cadena vacía al puerto de la IP indicada, se mostrará un mensaje indicando el puerto y el servicio que le corresponde dentro del array asociativo creado
        if (./socket $IP $i) &>/dev/null; then
            servicio=${SERVICIO[$i]:-Desconocido}
            echo "[+] Puerto $i abierto -> $servicio"
        fi & #Se manda a realizar en segundo plano
    done
}

#Se valida la ip, si no es válida se muestra el mensaje de error
if ! valida_ip "$IP"; then
    echo "IP inválida"
    exit 1
fi
#Se validan los hilos, si no son válidos se muestra el mensaje de error
if ! valida_hilos "$THREADS"; then
    echo "Número de hilos incorrectos, mínimo 1 máximo 500"
    exit 1
fi
#Se inicia la función port_scan pasando la ip y los hilos como parámetros
print_banner
port_scan "$IP" "$THREADS"


















