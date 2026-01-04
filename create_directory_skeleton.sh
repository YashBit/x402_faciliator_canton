#!/bin/bash

# Canton x402 Facilitator - Directory Structure Setup Script
# Run with: bash setup-canton-x402-facilitator.sh

set -e

PROJECT_ROOT="canton-x402-facilitator"

echo "🚀 Creating Canton x402 Facilitator directory structure..."

# Create root
mkdir -p "$PROJECT_ROOT"

# =============================================================================
# DAML DIRECTORIES
# =============================================================================

# Facilitator (Core)
mkdir -p "$PROJECT_ROOT/daml/Facilitator"

# Interface
mkdir -p "$PROJECT_ROOT/daml/Interface"

# Analytics
mkdir -p "$PROJECT_ROOT/daml/Analytics"

# Compliance
mkdir -p "$PROJECT_ROOT/daml/Compliance"

# Incentives
mkdir -p "$PROJECT_ROOT/daml/Incentives"

# Disputes (NEW)
mkdir -p "$PROJECT_ROOT/daml/Disputes"

# Merchant (NEW)
mkdir -p "$PROJECT_ROOT/daml/Merchant"

# Escrow (NEW)
mkdir -p "$PROJECT_ROOT/daml/Escrow"

# Subscriptions (NEW)
mkdir -p "$PROJECT_ROOT/daml/Subscriptions"

# =============================================================================
# BACKEND DIRECTORIES
# =============================================================================

mkdir -p "$PROJECT_ROOT/backend/x402-verifier"
mkdir -p "$PROJECT_ROOT/backend/ledger-subscriber"
mkdir -p "$PROJECT_ROOT/backend/http-gateway"
mkdir -p "$PROJECT_ROOT/backend/analytics-engine"
mkdir -p "$PROJECT_ROOT/backend/risk-monitor"
mkdir -p "$PROJECT_ROOT/backend/rate-limiter"

# New backend services
mkdir -p "$PROJECT_ROOT/backend/webhook-service"
mkdir -p "$PROJECT_ROOT/backend/dispute-manager"
mkdir -p "$PROJECT_ROOT/backend/payout-scheduler"

# =============================================================================
# OTHER DIRECTORIES
# =============================================================================

mkdir -p "$PROJECT_ROOT/widget/x402-trading-widget"
mkdir -p "$PROJECT_ROOT/integration/sample-amm"
mkdir -p "$PROJECT_ROOT/config"
mkdir -p "$PROJECT_ROOT/docs"

# =============================================================================
# CREATE PLACEHOLDER FILES
# =============================================================================

# Daml placeholders
touch "$PROJECT_ROOT/daml/Facilitator/PaymentRequest.daml"
touch "$PROJECT_ROOT/daml/Facilitator/AccessGrant.daml"
touch "$PROJECT_ROOT/daml/Facilitator/ServiceRegistry.daml"
touch "$PROJECT_ROOT/daml/Facilitator/Settlement.daml"

touch "$PROJECT_ROOT/daml/Interface/Ix402Payable.daml"

touch "$PROJECT_ROOT/daml/Analytics/TransactionLog.daml"
touch "$PROJECT_ROOT/daml/Analytics/VolumeTracker.daml"
touch "$PROJECT_ROOT/daml/Analytics/RevenueAttribution.daml"

touch "$PROJECT_ROOT/daml/Compliance/RegulatoryObserver.daml"
touch "$PROJECT_ROOT/daml/Compliance/TransactionLimit.daml"
touch "$PROJECT_ROOT/daml/Compliance/AMLScreening.daml"

touch "$PROJECT_ROOT/daml/Incentives/VolumeRebate.daml"
touch "$PROJECT_ROOT/daml/Incentives/LoyaltyReward.daml"
touch "$PROJECT_ROOT/daml/Incentives/ReferralBonus.daml"

touch "$PROJECT_ROOT/daml/Disputes/DisputeRequest.daml"
touch "$PROJECT_ROOT/daml/Disputes/DisputeEvidence.daml"
touch "$PROJECT_ROOT/daml/Disputes/DisputeResolution.daml"
touch "$PROJECT_ROOT/daml/Disputes/Refund.daml"

touch "$PROJECT_ROOT/daml/Merchant/MerchantApplication.daml"
touch "$PROJECT_ROOT/daml/Merchant/MerchantProfile.daml"
touch "$PROJECT_ROOT/daml/Merchant/PayoutConfig.daml"
touch "$PROJECT_ROOT/daml/Merchant/MerchantTier.daml"

touch "$PROJECT_ROOT/daml/Escrow/EscrowAgreement.daml"
touch "$PROJECT_ROOT/daml/Escrow/EscrowRelease.daml"
touch "$PROJECT_ROOT/daml/Escrow/EscrowDispute.daml"

touch "$PROJECT_ROOT/daml/Subscriptions/Plan.daml"
touch "$PROJECT_ROOT/daml/Subscriptions/Subscription.daml"
touch "$PROJECT_ROOT/daml/Subscriptions/BillingCycle.daml"

# Config placeholders
touch "$PROJECT_ROOT/config/facilitator.yaml"
touch "$PROJECT_ROOT/config/services.yaml"
touch "$PROJECT_ROOT/config/compliance.yaml"

# Doc placeholders
touch "$PROJECT_ROOT/docs/api-reference.md"
touch "$PROJECT_ROOT/docs/integration-guide.md"
touch "$PROJECT_ROOT/docs/deployment.md"

echo "✅ Directory structure created successfully!"
echo ""
echo "📁 Structure:"
find "$PROJECT_ROOT" -type d | sort
echo ""
echo "📄 Total files created: $(find "$PROJECT_ROOT" -type f | wc -l)"
