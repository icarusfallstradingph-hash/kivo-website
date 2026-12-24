#!/bin/bash
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
echo "Publishing the Kivo website to Vercel..."
npx --yes vercel@latest whoami >/dev/null 2>&1 || npx --yes vercel@latest login
npx --yes vercel@latest deploy --prod --yes
echo ""
echo "Finished. You can close this window."
read -n 1 -s -r -p "Press any key to close"
