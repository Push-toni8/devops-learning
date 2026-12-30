#!/bin/bash

ENVIRONMENT="PRODUCTION-api-PROD"
echo "Environment: $ENVIRONMENT"
echo "String Length: ${#ENVIRONMENT}"
echo "First 4 characters: ${ENVIRONMENT:0:4}"
echo "Next 4 characters: ${ENVIRONMENT:4:4}"

echo ""
echo " ===== STRING REPLACEMENT ====="
echo "Original String: $ENVIRONMENT"
UPDATED_ENVIRONMENT="${ENVIRONMENT/PROD/INT}"
echo "Updated String: $UPDATED_ENVIRONMENT"
echo "${ENVIRONMENT//PROD/INT}" # Inline replacement

echo ""
echo " ===== STRING COMPARISON ====="
read -p "Enter Environment: " ENVIRONMENT
if [ "$ENVIRONMENT" = "PROD" ]; then
    echo "Environment is PROD"
else
    echo "Environment is not PROD"
fi

echo ""
echo " ===== ENVIRONMENT IDENTIFICATION ====="
case "$ENVIRONMENT" in
    "PROD")
        echo "Environment is PROD"
        ;;
    "INT")
        echo "Environment is INT"
        ;;
    "SYT")
        echo "Environment is SYT"
        ;;
    *)
        echo "Unknown Environment"
        ;;
esac
