#!/bin/bash

# --- Nginx Provisioning Script ---
# Description: Installs Nginx and serves a custom HTML page.

# 1. Update system packages
echo "Updating packages..."
sudo apt-get update -y

# 2. Install Nginx (replaces Apache)
echo "Installing Nginx..."
sudo apt-get install nginx -y

# 3. Create the simple HTML page
echo "Creating HTML content..."
cat <<EOF | sudo tee /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Provisioned with Nginx</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background-color: #f4f4f9; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            height: 100vh; 
            margin: 0; 
        }
        .container { 
            text-align: center; 
            background: white; 
            padding: 3rem; 
            border-radius: 12px; 
            box-shadow: 0 4px 6px rgba(0,0,0,0.1); 
        }
        h1 { color: #2563eb; margin-bottom: 1rem; }
        p { color: #4b5563; font-size: 1.1rem; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Nginx is Running!</h1>
        <p>This server was automatically provisioned using a custom Bash script.</p>
    </div>
</body>
</html>
EOF

# 4. Set permissions
sudo chown www-data:www-data /var/www/html/index.html

# 5. Ensure Nginx is started and enabled
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "------------------------------------------------"
echo "Success! Nginx is installed and serving your page."
echo "------------------------------------------------"

