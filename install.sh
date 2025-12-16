#!/bin/bash
#
# AgriTicker Installation Script
# Installs AgriTicker as a system service
#

set -e

echo "======================================"
echo "  AgriTicker Installation"
echo "  CFAi Agricultural News Display"
echo "======================================"
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo "❌ Please run as regular user (not root)"
    echo "   The script will use sudo when needed"
    exit 1
fi

# Get the actual username
REAL_USER=$(whoami)
INSTALL_DIR="/home/$REAL_USER/agri-ticker"

echo "📁 Installation directory: $INSTALL_DIR"
echo "👤 User: $REAL_USER"
echo ""

# Check if we're in the right directory
if [ ! -f "agri_ticker.py" ]; then
    echo "❌ Error: agri_ticker.py not found"
    echo "   Please run this script from the agri-ticker directory"
    exit 1
fi

echo "📦 Installing Python dependencies..."
pip3 install --break-system-packages requests feedparser pyserial 2>&1 | grep -v "Requirement already satisfied" || true

echo ""
echo "🔧 Creating systemd service..."

# Create systemd service file
sudo tee /etc/systemd/system/agri-ticker.service > /dev/null << EOF
[Unit]
Description=AgriTicker - CFAi Agricultural News Display
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=$REAL_USER
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/agri_ticker.py
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

# Give time for display to connect
StartLimitInterval=200
StartLimitBurst=5

[Install]
WantedBy=multi-user.target
EOF

echo "✅ Service file created"
echo ""

echo "🔄 Reloading systemd..."
sudo systemctl daemon-reload

echo "✅ Enabling AgriTicker service..."
sudo systemctl enable agri-ticker.service

echo ""
echo "======================================"
echo "  Installation Complete!"
echo "======================================"
echo ""
echo "📋 Service Commands:"
echo "   Start:   sudo systemctl start agri-ticker"
echo "   Stop:    sudo systemctl stop agri-ticker"
echo "   Restart: sudo systemctl restart agri-ticker"
echo "   Status:  sudo systemctl status agri-ticker"
echo "   Logs:    sudo journalctl -u agri-ticker -f"
echo ""
echo "📝 Edit CFAi News:"
echo "   nano $INSTALL_DIR/agri_ticker.py"
echo "   (Look for 'CFAi Custom News - EASY TO EDIT')"
echo "   Then: sudo systemctl restart agri-ticker"
echo ""
echo "🚀 Starting AgriTicker now..."
sudo systemctl start agri-ticker

sleep 2
echo ""
sudo systemctl status agri-ticker --no-pager | head -15

echo ""
echo "✅ AgriTicker is running!"
echo "   The display will start automatically on boot"
echo ""
