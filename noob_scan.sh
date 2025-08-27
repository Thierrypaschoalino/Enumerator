#!/bin/bash

echo -e "Enumerator - ferramenta para automatizar varreduras de portas \n"

echo -e "Digite NC para scan com Netcat ou NM para scan no Nmap\n"

read input 

if [ $input == "NC" ]
then
echo -e "\nDigite o domínio a ser escaneado: \n"
read domain
echo -e "\nDeseja salvar o resultado em um arquivo de texto? [S] / [N]\n"
read choice
	if [ "$choice" == "N" ]
	then
	echo -e "\n Escaneando $domain .......\n"
	echo -e "Aguarde um momento\n"
	nc -z -w 1 -v $domain 21 22 23 25 53 80 110 111 135 139 143 443 445 3389 3306 5432 5900 8080 
	echo -e "\n Domínio escaneado com sucesso"

	elif [ "$choice" == "S" ]
	then
	echo -e "\n Escaneando $domain .......\n"
        echo -e "Aguarde um momento\n"
        nc -z -w 1 -v $domain 21 22 23 25 53 80 110 111 135 139 143 443 445 3389 3306 5432 5900 8080 2>&1 | tail -n 18 > "$domain.txt"
        echo -e "\n Domínio escaneado com sucesso\n"
	echo -e "\n Scan salvo."

	elif [ -z "$choice" ]
        then
        echo -e "\n Escaneando $domain .......\n"
        echo -e "Aguarde um momento\n"
        nc -z -w 1 -v $domain 21 22 23 25 53 80 110 111 135 139 143 443 445 3389 3306 5432 5900 8080 2>&1 | tail -n 18 > "$domain.txt"
        echo -e "\n Domínio escaneado com sucesso\n"
        echo -e "\n Scan salvo."
	
	else 
	echo -e "\n Opção inválida."
	fi

elif [ $input == "NM" ]
then
echo -e "\nDigite o domínio a ser escaneado: "
read domain
echo -e "\nDeseja salvar o resultado em um arquivo de texto? [S] / [N]\n"
read choice
echo -e "\nÓtimo, agora digite o tipo de scan a ser realizado (-sS, -sV, -A, -O, -sn ou para scan default deixar essa opção em branco): "
read type_scan
permitidos=("-sS" "-sV" "-A" "-O" "-sn" "")

valido=false
for arg in "${permitidos[@]}"; do
	if [ "$type_scan" == "$arg" ]; then
            valido=true
            break
        fi
done

	if [ $valido == true ]
	then
		if [ "$choice" == "N" ]
       		then
		echo -e "\nEscaneando $domain ......\n"
		nmap $type_scan $domain
		echo -e "\nDomínio escaneado com sucesso"
	
		elif [ "$choice" == "S" ]
                then
                echo -e "\nEscaneando $domain ......\n"
                nmap $type_scan $domain > $domain.txt
                echo -e "\nDomínio escaneado com sucesso\n"
		echo -e "\n Scan salvo."

		elif [ -z "$choice" ]
                then
                echo -e "\nEscaneando $domain ......\n"
                nmap $type_scan $domain > $domain.txt
                echo -e "\nDomínio escaneado com sucesso\n"
                echo -e "\n Scan salvo."

		else
		echo -e "\nOpção Inválida."
		fi
	else
	echo -e "\nTipo de scan inválido, tente novamente"
	fi
else 
echo -e "\nOpção inválida, tente novamente."
fi
