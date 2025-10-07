FROM python:3.11-slim


ARG HOST_UID=1000
ARG HOST_GID=1000

RUN apt update && apt install -y \
git \
sudo \
&& rm -rf /var/lib/apt/lists/*

RUN groupadd -g ${HOST_GID} developer && \
useradd -u ${HOST_UID} -g ${HOST_GID} -m developer && \
echo 'developer ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER developer
WORKDIR /code
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

ENV PATH="/home/developer/.local/bin:${PATH}"

COPY . .

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
