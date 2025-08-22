# syntax=docker/dockerfile:1.4

# ✅ Multi-arch compatible universal base image
FROM mcr.microsoft.com/devcontainers/base:bookworm

# Update and install core dependencies
RUN apt-get update && apt-get upgrade -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# R & survey stack
RUN apt-get update && apt-get install -y r-base && rm -rf /var/lib/apt/lists/*
RUN R -q -e "install.packages(c('tidyverse','survey','srvyr','janitor','arrow','quarto'))"

# Quarto (TODO)

# Optional: Set default shell to zsh
SHELL ["/bin/zsh", "-c"]

# Set work directory
WORKDIR /workspace

# Done
CMD ["bash"]
