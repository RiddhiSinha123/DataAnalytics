# Use Python 3.12 slim image
FROM python:3.12-slim

WORKDIR /app

# Create .dbt directory
RUN mkdir -p /root/.dbt

# Copy only necessary files first
COPY pyproject.toml uv.lock* ./DataAnalytics/
COPY riddhi_dbt/dbt_project.yml ./riddhi_dbt/
COPY riddhi_dbt/profiles.yml /root/.dbt/profiles.yml

# Install dependencies only
RUN pip install --no-cache-dir uv && \
    cd DataAnalytics && \
    uv sync --frozen

# Copy full project
COPY . /app

# Set environment variables
ENV PATH="/app/DataAnalytics/.venv/bin:$PATH"
ENV PYTHONUNBUFFERED=1
ENV DBT_PROFILES_DIR=/root/.dbt

WORKDIR /app/DataAnalytics/riddhi_dbt

CMD ["dbt", "build", "--target", "dev"]
