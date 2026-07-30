# Open Horizon Agent Home Assistant Add-on

This Home Assistant add-on installs and configures the Open Horizon Agent to connect your Home Assistant instance to an Open Horizon Management Hub.

## About

Open Horizon is an open-source edge computing platform that enables autonomous management of applications and machine learning workloads on edge devices. This add-on allows you to register your Home Assistant instance as an Open Horizon edge node, enabling you to deploy and manage edge services through the Open Horizon Management Hub.

## Installation

1. Navigate to the Home Assistant Add-on Store
2. Click on the three dots menu in the top right
3. Select "Repositories"
4. Add this repository URL
5. Find "Open Horizon Agent" in the add-on list
6. Click "Install"

## Configuration

Before starting the add-on, you need to configure the following options:

### Required Configuration

- **hzn_exchange_url**: The URL of your Open Horizon Exchange API (e.g., `https://exchange.example.com/v1`)
- **hzn_org_id**: Your organization ID in the Open Horizon Exchange

### Optional Configuration

- **hzn_fss_cssurl**: The URL of the Model Management System (MMS) CSS API
- **hzn_exchange_user_auth**: Authentication credentials for the Exchange (format: `username:password` or `iamapikey:apikey`)
- **hzn_node_id**: Custom node ID for this edge device (defaults to hostname if not specified)
- **agent_install_url**: URL to the agent installation script (defaults to latest release from GitHub)

### Example Configuration

```yaml
hzn_exchange_url: "https://exchange.example.com/v1"
hzn_fss_cssurl: "https://css.example.com/v1"
hzn_org_id: "myorg"
hzn_exchange_user_auth: "iamapikey:your-api-key-here"
hzn_node_id: "homeassistant-node-01"
```

## Usage

1. Configure the add-on with your Open Horizon Management Hub details
2. Start the add-on
3. Check the logs to verify successful installation and registration
4. Your Home Assistant instance is now registered as an Open Horizon edge node

## Verification

After starting the add-on, you can verify the installation by checking the logs. You should see:

- Agent installation confirmation
- Agent version information
- Node registration details

You can also verify registration in your Open Horizon Management Hub by listing nodes in your organization.

## Support

For issues related to:
- **This add-on**: Open an issue in the Getting-Started repository
- **Open Horizon**: Visit the [Open Horizon documentation](https://open-horizon.github.io/)
- **Home Assistant**: Visit the [Home Assistant community](https://community.home-assistant.io/)

## Architecture Support

This add-on supports the following architectures:

- aarch64 (ARM 64-bit)
- amd64 (x86-64)
- armhf (ARM 32-bit)
- armv7 (ARM v7)
- i386 (x86 32-bit)

## Links

- [Open Horizon Documentation](https://open-horizon.github.io/)
- [Open Horizon GitHub](https://github.com/open-horizon)
- [Home Assistant Add-on Documentation](https://developers.home-assistant.io/docs/add-ons)
