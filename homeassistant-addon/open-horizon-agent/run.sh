#!/usr/bin/with-contenv bashio

bashio::log.info "Starting Open Horizon Agent add-on..."

# Read configuration from options
HZN_EXCHANGE_URL=$(bashio::config 'hzn_exchange_url')
HZN_FSS_CSSURL=$(bashio::config 'hzn_fss_cssurl')
HZN_ORG_ID=$(bashio::config 'hzn_org_id')
HZN_EXCHANGE_USER_AUTH=$(bashio::config 'hzn_exchange_user_auth')
HZN_NODE_ID=$(bashio::config 'hzn_node_id')
AGENT_INSTALL_URL=$(bashio::config 'agent_install_url')

# Validate required configuration
if [ -z "$HZN_EXCHANGE_URL" ] || [ -z "$HZN_ORG_ID" ]; then
    bashio::log.error "Required configuration missing. Please configure HZN_EXCHANGE_URL and HZN_ORG_ID."
    exit 1
fi

bashio::log.info "Configuration loaded successfully"

# Export environment variables for Open Horizon
export HZN_EXCHANGE_URL
export HZN_FSS_CSSURL
export HZN_ORG_ID
export HZN_EXCHANGE_USER_AUTH
export HZN_NODE_ID

# Check if agent is already installed
if command -v hzn &> /dev/null; then
    bashio::log.info "Open Horizon Agent is already installed"
    
    # Check agent status
    if hzn node list &> /dev/null; then
        bashio::log.info "Agent is running and configured"
    else
        bashio::log.warning "Agent is installed but not configured properly"
    fi
else
    bashio::log.info "Installing Open Horizon Agent..."
    
    # Download and run the agent installation script
    curl -sSL "$AGENT_INSTALL_URL" -o /tmp/agent-install.sh
    chmod +x /tmp/agent-install.sh
    
    # Run the installation script
    if /tmp/agent-install.sh; then
        bashio::log.info "Open Horizon Agent installed successfully"
    else
        bashio::log.error "Failed to install Open Horizon Agent"
        exit 1
    fi
fi

# Display agent information
bashio::log.info "Open Horizon Agent Information:"
hzn version || bashio::log.warning "Could not retrieve agent version"
hzn node list || bashio::log.warning "Could not retrieve node information"

bashio::log.info "Open Horizon Agent add-on is running"

# Keep the container running
tail -f /dev/null
