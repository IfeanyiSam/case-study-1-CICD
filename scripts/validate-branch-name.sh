#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

BRANCH_NAME=${GITHUB_HEAD_REF:-${GITHUB_REF#refs/heads/}}

echo -e "${YELLOW}Validating branch name: $BRANCH_NAME${NC}"

# Check if branch name contains environment keywords
if [[ $BRANCH_NAME =~ (dev|staging|production) ]]; then
    echo -e "${GREEN}✓ Branch name is valid${NC}"
    exit 0
else
    echo -e "${RED}✗ Branch name validation failed${NC}"
    echo -e "${RED}Branch name must contain one of: dev, staging, production${NC}"
    echo -e "${YELLOW}Examples:${NC}"
    echo -e "  - feature/user-auth-dev"
    echo -e "  - hotfix/security-patch-production"
    echo -e "  - feature/api-improvements-staging"
    exit 1
fi