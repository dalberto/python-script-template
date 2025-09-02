# syntax=docker/dockerfile:1.9
FROM python:3.13-slim-bookworm as base

ARG APP_DIR
ENV APP_DIR=$APP_DIR \
    PAGER=less \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONPATH=$PYTHONPATH:/opt/

WORKDIR $APP_DIR

RUN echo '#!/bin/bash\napt-get clean && rm -rf /var/lib/apt/lists/*' > /usr/local/bin/remove_apt_cache \
    && chmod +x /usr/local/bin/remove_apt_cache

RUN apt-get update \
    && apt-get install --no-install-recommends -y curl less

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY pyproject.toml poetry.toml poetry.lock* ./
RUN --mount=type=cache,target=/root/.cache/pypoetry \
    apt-get install --no-install-recommends -y gcc git \
    && pip install poetry \
    && poetry install --no-interaction --no-root \
    && apt-get remove -y gcc git \
    && remove_apt_cache

COPY . .
CMD ["python", "-m", "src.main"]