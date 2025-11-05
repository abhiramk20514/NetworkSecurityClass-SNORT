#!/bin/bash

TARGET="192.168.1.130"

echo "🚀 STARTING AUTHORIZED MALWARE SIMULATION 🚀"
echo "Targeting: $TARGET"
echo ""

# Test 1: C2 - Cobalt Strike (Rule 1000301)
echo "[+] Simulating Cobalt Strike Beacon..."
echo -e "\x00\x00\x00\x01\x00\x00\x00\x01" | nc -w 1 $TARGET 4444
sleep 1

# Test 2: C2 - Emotet (Rule 1000303)
echo "[+] Simulating Emotet C2 Check-in..."
# We use port 8080 to bypass Nginx and test the rule directly
curl -H "Host: c2-malware.ga" http://$TARGET:8080 --connect-timeout 1 > /dev/null 2>&1
sleep 1

# Test 3: RANSOMWARE - LockBit (Rule 1000304)
echo "[+] Simulating LockBit Ransom Note..."
echo "This file is Restore-My-Files.txt" | nc -w 1 $TARGET 445
sleep 1

# Test 4: RANSOMWARE - REvil (Rule 1000305)
echo "[+] Simulating REvil Ransom Note..."
echo "All files encrypted. Read HELP_DECRYPT.txt" | nc -w 1 $TARGET 445
sleep 1

# Test 5: SPYWARE - Keylogger (Rule 1000306)
echo "[+] Simulating Keylogger Data Exfil..."
echo -e "Subject: Logs\nUser typed: password123" | nc -w 1 $TARGET 25
sleep 1

# Test 6: EXPLOIT KIT - Angler (Rule 1000308)
echo "[+] Simulating Angler Exploit Kit..."
# We use port 8080 to bypass Nginx
curl http://$TARGET:8080/page.html --data "This page contains Angler exploit" -s --connect-timeout 1 > /dev/null 2>&1

echo ""
echo "✅ Simulation Complete. Check Snort!"
