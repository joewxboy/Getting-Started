# Open Horizon Service Template

This template provides a starting point for creating new Open Horizon edge services. It includes all the necessary files and structure to build, test, publish, and deploy your service to Open Horizon edge nodes.

## Template Structure

This template includes:
- **Makefile** - Build automation with all standard Open Horizon service targets
- **Dockerfile** - Container definition for your service
- **service.json** - Service definition for the Open Horizon Exchange
- **service.policy.json** - Service policy for policy-based deployment
- **deployment.policy.json** - Deployment policy defining where/how to deploy
- **node.policy.json** - Example node policy for edge nodes
- **README.md** - This file (replace with your service documentation)

## Prerequisites

Before using this template, ensure you have:

1. **Open Horizon Management Hub**: Either install your own hub or have access to an existing one
   - [Install Open Horizon Management Hub](https://open-horizon.github.io/quick-start)
   - Or apply for a [temporary account](https://wiki.lfedge.org/display/LE/Open+Horizon+Management+Hub+Developer+Instance)

2. **Edge Node**: An x86/ARM device with the Open Horizon agent (`anax`) installed
   - Verify installation: `hzn version`
   - Check agent status: `hzn node list`

3. **Docker Hub Account**: For publishing your container images
   - Create account at [hub.docker.com](https://hub.docker.com)
   - Login locally: `docker login`

4. **Development Tools** (recommended):
   - `git`, `make`, `jq`, `curl`
   - Install via your package manager (apt, yum, brew, etc.)

## Getting Started

### 1. Copy the Template

Copy this template directory to create your new service:

```bash
cp -r service-template ../my-new-service
cd ../my-new-service
```

### 2. Customize the Configuration

Edit the **Makefile** and update these variables:

```makefile
DOCKER_HUB_ID ?= your-dockerhub-id
export SERVICE_NAME ?= my-service-name
export SERVICE_VERSION ?= 1.0.0
```

You can also set these as environment variables instead of editing the Makefile:

```bash
export DOCKER_HUB_ID=my-dockerhub-id
export SERVICE_NAME=my-service-name
export SERVICE_VERSION=1.0.0
```

### 3. Implement Your Service

1. **Update the Dockerfile**: Add your base image, dependencies, and application code
2. **Add your application files**: Copy your source code into the directory
3. **Update service.json**: Modify the description, documentation URL, and deployment configuration
4. **Customize policies**: Adjust constraints and properties in the policy files as needed

### 4. Build and Test Locally

Build your container:
```bash
make build
```

Run it locally:
```bash
make run
```

Test your service (customize the `test` target in Makefile):
```bash
make test
```

Stop the container:
```bash
make stop
```

### 5. Publish to Open Horizon

Create a signing key pair (one-time setup):
```bash
hzn key create yourcompany youremail@example.com
```

Push your container to Docker Hub:
```bash
make push
```

Publish your service and policies to the Exchange:
```bash
make publish
```

### 6. Deploy to Edge Nodes

Register your edge node with the deployment policy:
```bash
make agent-run
```

Watch for agreement formation:
```bash
watch hzn agreement list
```

When done, unregister the node:
```bash
make agent-stop
```

## Makefile Targets

### Development Targets
- `make build` - Build the Docker container
- `make dev` - Open a shell in the container for development
- `make run` - Run the container locally
- `make test` - Test the running service
- `make stop` - Stop the running container
- `make clean` - Remove the container and image

### Publishing Targets
- `make push` - Push container to Docker Hub
- `make publish` - Publish service, service policy, and deployment policy
- `make publish-service` - Publish only the service definition
- `make publish-service-policy` - Publish only the service policy
- `make publish-deployment-policy` - Publish only the deployment policy
- `make publish-pattern` - Publish a deployment pattern (optional)

### Deployment Targets
- `make agent-run` - Register node with policy-based deployment
- `make agent-run-pattern` - Register node with pattern-based deployment
- `make agent-stop` - Unregister the node
- `make deploy-check` - Check deployment compatibility

### Utility Targets
- `make check` - Display the service definition with variables expanded
- `make log` - View event and service logs
- `make distclean` - Deep clean (remove all containers and images)

## Service Configuration Files

### service.json
Defines your service for the Open Horizon Exchange. Key fields:
- `url` - Unique service identifier
- `version` - Service version (semantic versioning)
- `arch` - Target architecture(s)
- `deployment.services` - Container configuration

### deployment.policy.json
Defines where and how your service should be deployed:
- `constraints` - Node requirements (e.g., `purpose == network-edge`)
- `properties` - Additional deployment properties
- `serviceVersions` - Which service versions to deploy

### service.policy.json
Defines service-level policies:
- `properties` - Service capabilities and characteristics
- `constraints` - Requirements for nodes running this service

### node.policy.json
Example policy for edge nodes:
- `properties` - Node characteristics (e.g., `purpose`, `location`)
- `constraints` - Service requirements

## Customization Tips

1. **Port Mapping**: If your service exposes ports, add them to `service.json`:
   ```json
   "ports": [
     {
       "HostIP": "0.0.0.0",
       "HostPort": "8080:8080/tcp"
     }
   ]
   ```

2. **Environment Variables**: Add environment variables in `service.json`:
   ```json
   "environment": [
     "MY_VAR=value"
   ]
   ```

3. **Service Dependencies**: If your service requires other services:
   ```json
   "requiredServices": [
     {
       "url": "other-service",
       "org": "myorg",
       "version": "[1.0.0,2.0.0)",
       "arch": "amd64"
     }
   ]
   ```

4. **User Input**: For configurable services, define user inputs:
   ```json
   "userInput": [
     {
       "name": "MY_CONFIG",
       "label": "Configuration value",
       "type": "string",
       "defaultValue": "default"
     }
   ]
   ```

## Debugging

If you encounter issues:

1. **Check service logs**: `make log`
2. **Verify service definition**: `make check`
3. **Test deployment compatibility**: `make deploy-check`
4. **Check agent status**: `hzn node list`
5. **View agreements**: `hzn agreement list`
6. **Check event logs**: `hzn eventlog list`

## Best Practices

1. **Version Control**: Initialize a git repository for your service
2. **Documentation**: Update this README with service-specific information
3. **Testing**: Implement comprehensive tests in the `test` target
4. **Security**: Follow container security best practices
5. **Logging**: Implement proper logging in your service
6. **Resource Limits**: Consider adding resource constraints in service.json

## Additional Resources

- [Open Horizon Documentation](https://open-horizon.github.io/)
- [Open Horizon Examples](https://github.com/open-horizon/examples)
- [Open Horizon Services](https://github.com/open-horizon-services)
- [Example Service: web-helloworld-python](https://github.com/open-horizon-services/web-helloworld-python)

## Contributing

When contributing your service to the open-horizon-services project:

1. Follow the naming convention:
   - Building-block services: `service-<name>` (e.g., `service-mqtt`)
   - Top-level solutions: `<Name>` with capitalization (e.g., `Achatina`)

2. Contact the maintainers via the [Open Horizon Matrix chat](https://chat.lfx.linuxfoundation.org/#/room/#open-horizon-examples:chat.lfx.linuxfoundation.org)

3. Include all required files from this template

4. Provide comprehensive documentation

## License

Replace this section with your chosen license.

## Authors

- Your Name (@your-github-username)

---

**Need help?** Open an issue in your service repository or ask in the Open Horizon community channels.
