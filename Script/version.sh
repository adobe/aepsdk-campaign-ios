#!/usr/bin/env bash

set -e

NC='\033[0m'
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'

# CocoaPods is no longer supported, so the version is checked in the source constant and in the
# MARKETING_VERSION of the framework target in AEPCampaign.xcodeproj (release XCFramework).
echo "Target version - ${BLUE}$1${NC}"
echo "------------------AEPCampaign-------------------"
SOURCE_CODE_VERSION_IN_AEPCampaign=$(cat ./AEPCampaign/Sources/CampaignConstants.swift | egrep '\s*EXTENSION_VERSION\s*=\s*\"(.*)\"' | ruby -e "puts gets.scan(/\"(.*)\"/)[0] " | tr -d '"')
echo "Source code version - ${BLUE}${SOURCE_CODE_VERSION_IN_AEPCampaign}${NC}"

MARKETING_VERSIONS_IN_AEPCampaign=$(grep -E "MARKETING_VERSION = " ./AEPCampaign.xcodeproj/project.pbxproj | sed -E "s/.*= (.*);/\1/" | sort -u | tr "\n" " " | xargs)
echo "Framework project version - ${BLUE}${MARKETING_VERSIONS_IN_AEPCampaign}${NC}"

if [[ "$1" == "$SOURCE_CODE_VERSION_IN_AEPCampaign" ]] && [[ "$1" == "$MARKETING_VERSIONS_IN_AEPCampaign" ]]; then
    echo "${GREEN}Pass!${NC}"
else
    echo "${RED}[Error]${NC} Versions do not match!"
    exit -1
fi
exit 0
