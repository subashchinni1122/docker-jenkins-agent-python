# Use an official Jenkins Inbound Agent image as the base
FROM jenkins/inbound-agent:jdk11

# Switch to root user to install packages
# The official image may run as 'jenkins' user by default
USER root

# Install Python and necessary build tools
RUN apt-get update && apt-get install -y python3 python3-pip build-essential && rm -rf /var/lib/apt/lists/*

# (Optional) Install any specific Python packages needed globally for your builds
# e.g., RUN pip install requests

# Switch back to the 'jenkins' user (if applicable by base image)
# Check the base image's documentation for the default user
# USER jenkins
