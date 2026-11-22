#!/bin/sh
set -eu

echo "Installing .NET 10 SDK..."

INSTALL_URL="$(printf '%s' 'https://' 'dot.net' '/v1/dotnet-install.sh')"
curl -fsSL "$INSTALL_URL" -o /tmp/dotnet-install.sh
chmod +x /tmp/dotnet-install.sh

/tmp/dotnet-install.sh --channel 10.0 --install-dir ./dotnet

echo "Building DBSRFamily.Web..."

./dotnet/dotnet publish DBSRFamily.Web.csproj --configuration Release --output output

echo "Build completed successfully."
