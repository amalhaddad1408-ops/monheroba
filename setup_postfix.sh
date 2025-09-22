
#!/bin/bash

# Update the package list
apt-get update

# Install Postfix and other required packages
apt-get install -y postfix mailutils bind9-dnsutils postfix-policyd-spf-python opendkim opendkim-tools

# Configure Postfix
# Create a backup of the main.cf if it exists
if [ -f /etc/postfix/main.cf ]; then
    cp /etc/postfix/main.cf /etc/postfix/main.cf.bak
fi

# Write the Postfix main configurataion
cat <<EOL > /etc/postfix/main.cf
# Postfix main configuration file for  domain              

# Define the local machine as the only place to accept mail from
inet_interfaces = loopback-only

# Set your hostname
myhostname =  domain              

# Disable relay host, so no external SMTP server is used
relayhost = 

# Ensure local mail delivery is enabled
mydestination =  domain              

# Disable SMTP authentication (since we're not relaying)
smtp_sasl_auth_enable = no
smtpd_sasl_auth_enable = no
smtp_sasl_security_options = noanonymous

# Disable TLS for outgoing mail (since no external server is used)
smtp_tls_security_level = none

# Set the Postfix queue settings for basic use
queue_directory = /var/spool/postfix
command_directory = /usr/sbin
daemon_directory = /usr/lib/postfix/sbin

# Mailbox settings (optional)
mailbox_size_limit = 0
recipient_delimiter = +
EOL

# Configure Postfix master.cf for policyd-spf
cat <<EOL >> /etc/postfix/master.cf
policyd-spf  unix  -       n       n       -       0       spawn
    user=policyd-spf argv=/usr/bin/policyd-spf
EOL

# Create OpenDKIM directories and files
mkdir -p /etc/opendkim/keys
cat <<EOL > /etc/opendkim/signing.table
*@ domain                  default._domainkey. domain              
EOL

# Restart Postfix to apply changes
service postfix restart

# Display the public IP address
curl -s http://checkip.amazonaws.com

# General mail configuration type
echo "General mail configuration type: 2"
echo "Mail domain name:  domain              "
