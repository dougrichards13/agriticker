# Galactic Unicorn Scroller

Professional scrolling news ticker for agricultural and financial intelligence, designed by Smart Factory. This is a free-to-use/modify project built for fun. The feeds I choose are all agriculture and finance since I use it at my clients office but, the feeds are super easy to change to anything you want to display. Note that this is for the Galactic Unicorn. I have a seperate project for the Cosmic Unicorn. Sure, I could have just changed the code to account for the display but I wanted the Cosmic display to be more graphical. 

## 📺 Features

- **Real Agricultural News** - Live headlines from NewsAPI
- **Real Weather Data** - Current conditions from major farming regions (Iowa, Kansas)
- **Commodity & Input Pricing** - Market prices for crops and farm inputs
- **CFAi Custom News** - Easy-to-edit custom headlines
- **Colorful Display** - Each headline in vibrant, changing colors
- **Auto-Updates** - Refreshes every 5 minutes with latest data

Obviuosly, you can use any API you want here. I originally built this to monitor global cyberthreats but decided I didn't like the headlines. 

## 🔧 Hardware Requirements

- Raspberry Pi (any model with USB)
- Pimoroni Galactic Unicorn LED matrix display (53×11 pixels)
- USB-C cable (for power and data to display)
- Internet connection

## Quick Installation

### On a Fresh Raspberry Pi:

1. **Copy the agri-ticker folder** to `/home/[username]/agri-ticker`

2. **Run the installer:**
   ```bash
   cd ~/agri-ticker
   chmod +x install.sh
   ./install.sh
   ```

3. **Done!** The ticker starts automatically and will auto-start on boot.

## Manual Installation (if needed)

```bash
# Install dependencies
pip3 install --break-system-packages requests feedparser pyserial

# Deploy MicroPython code to Galactic Unicorn
cd ~/threat-display
mpremote connect /dev/ttyACM0 cp pico_display.py :main.py
mpremote connect /dev/ttyACM0 reset

# Install as service
cd ~/agri-ticker
./install.sh
```

## Adding Custom Headlines

To change this just edit in Python the def 'get_cfai_news...' 

1. **Stop the ticker:**
   ```bash
   sudo systemctl stop agri-ticker
   ```

2. **Edit the file:**
   ```bash
   nano ~/agri-ticker/agri_ticker.py
   ```
   
   Search for: `CFAi Custom News - EASY TO EDIT`
   
   Add your headlines:
   ```python
   custom_headlines = [
       "CFAi: New loan program launching Q2",
       "CFAi: Team meeting Friday at 2PM",
       "CFAi: Record quarter announced",
   ]
   ```

3. **Save and restart:**
   ```bash
   sudo systemctl restart agri-ticker
   ```

## 🎛️ Service Management

```bash
# Start
sudo systemctl start agri-ticker

# Stop
sudo systemctl stop agri-ticker

# Restart (after editing news)
sudo systemctl restart agri-ticker

# Check status
sudo systemctl status agri-ticker

# View live logs
sudo journalctl -u agri-ticker -f
```

## API Configuration

The NewsAPI key is embedded in `agri_ticker.py` (line ~30):
```python
NEWS_API_KEY = "your_key_here"
```

To get your own key (free):
1. Visit https://newsapi.org/register
2. Copy your API key
3. Replace the key in `agri_ticker.py`
4. Restart the service

## 📊 What's Displayed

The ticker shows:
1. **CFAi Timestamp** - Current date/time update marker
2. **CFAi Custom News** - Your headlines (if any)
3. **Real Ag News** - Latest agricultural headlines (3 items)
4. **Weather** - Real-time conditions from farming regions
5. **Commodity Prices** - Corn, wheat, soybeans, milk, cattle
6. **Input Prices** - Fertilizer, seed, fuel, herbicide
7. **Mixed Content** - AgTech, Finance, Sustainability, Markets (5 items)

Each category shows in a different vibrant color!

## Project Structure

```
agri-ticker/
├── agri_ticker.py              # Main application
├── install.sh                  # Installation script
├── EDIT_CFAI_NEWS.txt         # Quick edit guide
├── ROLLBACK_INSTRUCTIONS.txt  # Version rollback guide
├── README.md                   # This file
└── agri_ticker_BACKUP_*.py    # Backup versions
```

## Deploying to Another Pi

1. **Copy the entire folder:**
   ```bash
   scp -r ~/agri-ticker pi@[new-pi-ip]:~/
   ```

2. **On the new Pi, run installer:**
   ```bash
   cd ~/agri-ticker
   ./install.sh
   ```

3. **Done!** Everything installs automatically.

## Troubleshooting

### Display not showing anything
```bash
# Check if service is running
sudo systemctl status agri-ticker

# Check logs for errors
sudo journalctl -u agri-ticker -n 50

# Check if display is connected
ls /dev/ttyACM*

# Restart service
sudo systemctl restart agri-ticker
```

### Display shows garbled text
- The Pico needs MicroPython firmware (done during manual install)
- Check: `mpremote connect /dev/ttyACM0 exec "print('hello')"`

### No news appearing
- Check internet connection
- Verify NewsAPI key is valid
- Check logs: `sudo journalctl -u agri-ticker -f`

### Service won't start
```bash
# Check for errors
sudo journalctl -u agri-ticker -n 50

# Try manual start for detailed errors
cd ~/agri-ticker
python3 agri_ticker.py
```


## Customization

### Change colors
Edit `COLORS` array in `agri_ticker.py` (line ~32)

### Change update frequency
Edit refresh interval in `update()` method (currently 300 seconds = 5 minutes)

### Add more news sources
Add methods like `get_real_ag_news()` and include in `build_ticker_feed()`

## License

For internal CFAi use. Respects all API provider terms of service:
- NewsAPI.org
- Open-Meteo
- USDA NASS

---

**Built for CFAi Innovation Team** 🚜💡

*Making agricultural intelligence visible*
