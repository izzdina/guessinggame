
#!/bin/bash

# Fonction pour compter les fichiers
compter_fichiers() {
    nombre=$(find . -maxdepth 1 -type f | wc -l)
    echo "$nombre"
}

# Recuperer le nombre de fichiers
total=$(compter_fichiers)

echo "Bienvenue dans Guessing Game !"
echo "Combien de fichiers se trouvent dans ce repertoire ?"

reponse=-1

# Boucle principale du jeu
while [ "$reponse" -ne "$total" ]
do
    read -p "Votre estimation : " reponse

    if ! [[ "$reponse" =~ ^[0-9]+$ ]]; then
        echo "Veuillez saisir un nombre valide."
        reponse=-1
    elif [ "$reponse" -lt "$total" ]; then
        echo "Votre estimation est trop basse !"
    elif [ "$reponse" -gt "$total" ]; then
        echo "Votre estimation est trop haute !"
    fi
done

echo "Felicitations ! Vous avez trouve le bon nombre !"
echo "Fin du jeu."
