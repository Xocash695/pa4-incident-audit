FROM python:3.12-slim
ARG SEED=32
LABEL org.bytown.seed=$SEED
LABEL org.bytown.course=NET2008
WORKDIR /app
COPY linkwatch.py ./
COPY data/ ./data/
COPY server.py  ./
EXPOSE 8832
CMD ["python", "server.py"]
