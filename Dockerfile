# Use the golden base image hosted in GAR
FROM australia-southeast1-docker.pkg.dev/sysdig-20240916/golden-base/golden-base:1.0.0

# Add something trivial so it’s clearly a different image
RUN echo "This image is based on the Bullish Golden Base" > /app/NOTICE.txt

# Copy script with correct owner (and mode if your Docker supports it)
# If --chmod isn't supported in your Docker version, drop it; --chown is enough.
COPY --chown=app:app --chmod=0755 hello.sh /app/hello.sh

CMD ["/app/hello.sh"]
