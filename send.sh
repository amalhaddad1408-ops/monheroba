#!/bin/bash

# Define the sender's name and email
SENDER_NAME="avoid veggies"
SENDER_EMAIL="ToxicFoods@antivirensoftware.com"

# Ensure msg.html exists before proceeding
if [ ! -f "msg.html" ]; then
    echo "Error: msg.html not found. Exiting."
    exit 
fi

# Encode the HTML content in Base64
HTML_CONTENT=$(base64 msg.html)

# Loop through each email in the list file
while IFS= read -r email
do
    echo "Sending email to: $email"

    # Send the email using Postfix with Base64 encoded HTML content
    cat <<EOF | /usr/sbin/sendmail -t
To: $email
From: "$SENDER_NAME" <$SENDER_EMAIL>
Subject: ️ ⚠️ 5 Toxic Foods your Family Eats ️⚠️
MIME-Version: 1.0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64
List-Unsubscribe-Post: List-Unsubscribe=One-Click
$HTML_CONTENT

EOF


  done < list.txt  # Ensure this matches your actual email list file