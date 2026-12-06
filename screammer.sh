#!/bin/bash

# Fonction pour afficher l'animation initiale
show_initial_animation() {
    for i in {1..5}; do
        echo "."
        sleep 0.5
        clear
        echo ".."
        sleep 0.5
        clear
        echo "..."
        sleep 0.5
        clear
    done
}

# Fonction pour récupérer l'adresse IP de l'utilisateur
get_ip_address() {
    ip_address=$(curl -s https://api.ipify.org?format=text)
    echo $ip_address
}

# Fonction pour afficher le screamer ASCII
show_screamer() {
    clear
    cat << "EOF"
        ▄▀█▀▄   █▀▄  ▄▄▀
      █▀▀█▄▀▄▀▀█▀▄▀▀▀▄▀█▄▀▀█▄▄▄
     █▄▀▄▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
   ██▄▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▀█
  █▄▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█
 █▄▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█
█▀▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▀█
EOF
}

# Exécuter les fonctions
show_initial_animation
ip_address=$(get_ip_address)
show_screamer
echo "Votre adresse IP est: $ip_address"
