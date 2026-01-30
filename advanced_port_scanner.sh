#!/bin/bash
echo"Advanced Port Scanner -Kali Linux"
echo "Using in-built Nmap"

#Input target
echo -n "Enter Target IP Address: "
read target

#validate input 
if [[ -z "$target" ]];then
  echo "Error: Target IP cannot be empty"
  exit 1
fi

#Menu
echo ""
echo "Select Scan Type: "
echo "1) Baic Port Scan"
echo "2) Full Port Scan"
echo "3) Service Version Scan"
echo "4) OS Detection Scan"
echo "5) Aggressive Scan"
echo ""

read -p "Enter choice(1-5): " choice

#Output file with timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
output="scan_$timestamp.txt"

case $choice in
 1)
  echo "Running Basic Port Scan.."
  nmp $target -oN $output
  ;;
 2)
  echo "Running Full Port Scan.."
  nmap $target -oN $output
  ;;
 3) 
  echo "Running Service Version Scan.."
  nmap -sV $target -oN $output
  ;;
 4)
  echo "Running OS Detection Scan.."
  sudo nmap -O $target -oN $output
  ;;
 5)
  echo "Running Aggressive Scan.."
  sudo nmap -A $target -oN $output
  ;;
 *)
   echo "Invalid option selected"
   exit 1
esac

echo ""
echo "Scan completed successfully"
echo "Result saved in file: $output"
