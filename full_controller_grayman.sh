#!/bin/bash

while true; do
	echo "Elegir una opción: "
	echo -e "1) Ingresar el PUERTO a escuchar\n2) Puertos abiertos del sistema\n3) Ver servicios LISTEN | PID | PUERTO \n4) Ver servicios ESTABLISHED | PID | PUERTO\n5)Ver eventos de red [dmseg]\n0) Salir del programa\n"
	read -p "Selecciona una opción: " ELECCION
	case $ELECCION in
		1)
			echo -e "\nElija el PUERTO a ser escuchado:"
			read PUERTO
			echo "En escucha del Puerto: ${PUERTO}" > eleccion_del_usuario.txt
			echo "netstat -anp | grep ':${PUERTO}' | head -n 12" > comando_seleccionado.txt
			clear
			;;
		2)
			echo "Lista de puertos abiertos en el sistema" > eleccion_del_usuario.txt
			echo "netstat -tuln | grep LISTEN | head -n 12" > comando_seleccionado.txt
			clear
			;;
		3)
			echo "APUNTA al PUERTO | PID del proceso | Servicio" > eleccion_del_usuario.txt
			echo "sudo lsof -i -n -P | grep LISTEN | awk '{print \$9,\$2, \$1}'" > comando_seleccionado.txt
			clear
			;;
		4)
			echo "Lista de conexiones ESTABLISHED en el sistema" > eleccion_del_usuario.txt
			echo "netstat -tn | grep ESTABLISHED | head -n 12" > comando_seleccionado.txt
			clear
			;;
		5)
			echo "Ver eventos de red" > eleccion_del_usuario
			echo "sudo /bin/dmesg | tail -n 13 | fold -w 180" > commando_seleccionado.txt
			;;
		0)
			echo -e "\nSaliendo del programa"
			break
			;;
		*)
			echo -e "\nOpción invalida, elige una opción válida"
			clear
			;;
	esac
done
