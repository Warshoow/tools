FROM python:3.12-slim
# ffmpeg : earshot en a besoin pour écrire ogg, mp3, webm, m4a.
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg git \
 && rm -rf /var/lib/apt/lists/*
ARG EARSHOT_REF=main
RUN pip install --no-cache-dir "earshot @ git+https://github.com/Leonxlnx/earshot@${EARSHOT_REF}"
# numba compile ses boucles au premier son : le cache vit dans un volume pour ne compiler qu'une fois.
ENV NUMBA_CACHE_DIR=/cache/numba EARSHOT_HOME=/cache/earshot HOME=/cache
WORKDIR /work
ENTRYPOINT ["earshot"]
