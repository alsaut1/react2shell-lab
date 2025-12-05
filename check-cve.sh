#!/bin/bash

echo "=== CVE-2025-55182 Vulnerability Check ==="
echo ""

# Парси версии правильно
REACT_VERSION=$(grep '"react":' package.json | sed 's/.*"\([^"]*\)".*/\1/')
NEXT_VERSION=$(grep '"next":' package.json | sed 's/.*"\([^"]*\)".*/\1/')

echo "📦 Dependencies:"
echo "   React: $REACT_VERSION"
echo "   Next.js: $NEXT_VERSION"
echo ""

# Проверь уязвимость
VULNERABLE=0

if [[ "$REACT_VERSION" =~ ^19\.(0|1|2)\. ]]; then
    echo "🔴 VULNERABLE React version: $REACT_VERSION"
    VULNERABLE=1
fi

if [[ "$NEXT_VERSION" =~ ^(15|16)\. ]]; then
    echo "🔴 VULNERABLE Next.js version: $NEXT_VERSION"
    VULNERABLE=1
fi

if [ $VULNERABLE -eq 1 ]; then
    echo ""
    echo "⚠️  CVE-2025-55182 DETECTED!"
    echo ""
    echo "Testing RCE..."
    cd exploit
    
    python3 rce_final.py "echo 'EXPLOITED' > /tmp/cve_test.txt &" 2>/dev/null
    sleep 2
    
    if [ -f /tmp/cve_test.txt ]; then
        echo "✅ RCE CONFIRMED!"
        cat /tmp/cve_test.txt
        rm /tmp/cve_test.txt
    fi
else
    echo "✅ Patched or not vulnerable"
fi
