#!/bin/bash

# === Génération d'opérations mathématiques ===

generate_operation() {
    local difficulty=$1
    local num1 num2 operator operation answer
    
    case $difficulty in
        1)
            # Facile: Addition/Soustraction 1-10
            num1=$((RANDOM % 10 + 1))
            num2=$((RANDOM % 10 + 1))
            operator=$([ $((RANDOM % 2)) -eq 0 ] && echo "+" || echo "-")
            operation="$num1 $operator $num2"
            ;;
        2)
            # Moyen: Multiplication 1-12
            num1=$((RANDOM % 12 + 1))
            num2=$((RANDOM % 12 + 1))
            operator="*"
            operation="$num1 $operator $num2"
            ;;
        3)
            # Difficile: Mélange 1-100
            num1=$((RANDOM % 100 + 1))
            num2=$((RANDOM % 100 + 1))
            op_choice=$((RANDOM % 4))
            case $op_choice in
                0) operator="+" ;;
                1) operator="-" ;;
                2) operator="*" ;;
                3) 
                    operator="/"
                    # S'assurer que c'est divisible
                    num2=$((num1 % num2 == 0 ? num2 : 1))
                    ;;
            esac
            operation="$num1 $operator $num2"
            ;;
    esac
    
    # Calculer le résultat
    answer=$(echo "$operation" | bc -l 2>/dev/null || echo "0")
    answer=$(printf "%.0f" "$answer" 2>/dev/null || echo "0")
    
    # Exporter les variables
    OPERATION="$operation"
    RESULT="$answer"
}
