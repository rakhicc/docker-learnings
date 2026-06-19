FROM docker:25-git

WORKDIR /app

# Copy script into container
COPY builder.sh /builder.sh

# Make it executable
RUN chmod +x /builder.sh

# Run script when container starts
ENTRYPOINT ["/builder.sh"]