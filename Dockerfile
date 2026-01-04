FROM codercom/code-server:latest

USER root
# Install extra packages if needed
# RUN apt-get update && apt-get install -y git curl

USER coder

# Render will inject PORT, but we standardize on 8080
ENV PORT=8080
ENV PASSWORD=changeme

EXPOSE 8080

CMD ["--host", "0.0.0.0", "--port", "8080", "--auth", "password"]
