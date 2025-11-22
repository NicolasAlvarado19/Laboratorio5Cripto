#!/bin/bash

echo "=========================================="
echo "   REPORTE COMPLETO - LABORATORIO SSH"
echo "=========================================="
echo ""

for i in 1 2 3 4; do
    echo ""
    echo "╔════════════════════════════════════════╗"
    echo "║         CLIENTE C${i}                      ║"
    echo "╚════════════════════════════════════════╝"
    echo ""
    
    # Versión SSH
    echo "📌 Versión SSH:"
    tshark -r captura_c${i}.pcap -Y "ssh.protocol" -T fields -e ssh.protocol | head -1
    
    # Total de paquetes SSH
    echo ""
    echo "📦 Total de paquetes SSH:"
    tshark -r captura_c${i}.pcap -Y ssh | wc -l | xargs
    
    # Tamaño del KEI del cliente
    echo ""
    echo "🔑 Key Exchange Init (Cliente):"
    echo "   Frame Number | Length | Source IP"
    tshark -r captura_c${i}.pcap -Y "ssh.message_code == 20" -T fields -e frame.number -e frame.len -e ip.src | head -1
    
    # Primeros 10 paquetes SSH
    echo ""
    echo "📊 Primeros 10 paquetes SSH:"
    echo "   Frame# | Length | Message Code | Protocol"
    tshark -r captura_c${i}.pcap -Y ssh -T fields -e frame.number -e frame.len -e ssh.message_code -e ssh.protocol | head -10
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
done

echo ""
echo "=========================================="
echo "   FIN DEL REPORTE"
echo "=========================================="
