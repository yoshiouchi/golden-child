# Now based on Debian golden base v1.0.1
FROM australia-southeast1-docker.pkg.dev/sysdig-20240916/golden-base/golden-base:1.0.1

# Keep something trivial + script
RUN echo "Child built on Bullish Golden Base v1.0.1" > /app/NOTICE.txt
COPY --chown=app:app --chmod=0755 hello.sh /app/hello.sh
CMD ["/app/hello.sh"]

