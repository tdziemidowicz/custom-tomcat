# Use specific version tag for stability in production (as of 2025)
FROM tomcat:11.0-jdk17-temurin

# Hardening: Remove default webapps (Manager, Docs, etc.) to reduce attack surface
RUN rm -rf /usr/local/tomcat/webapps/* && \
    rm -rf /usr/local/tomcat/webapps.dist

# Security: Create a non-root user to run the process
RUN groupadd -r tomcat && useradd -r -g tomcat tomcat

# Ensure the tomcat user owns the relevant directories
RUN chown -R tomcat:tomcat /usr/local/tomcat

# Production: Limit file permissions on configuration
RUN chmod 400 /usr/local/tomcat/conf/* && \
    chmod 750 /usr/local/tomcat/conf

# Switch to non-root user for runtime
USER tomcat

# Default Tomcat port
EXPOSE 8080
