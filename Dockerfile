FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
	PYTHONUNBUFFERED=1 \
	HOWDY_CAMERA_DEVICE=/dev/video0

RUN apt-get update \
	&& apt-get install -y --no-install-recommends libglib2.0-0 libgomp1 ca-certificates curl bzip2 build-essential cmake libopenblas-dev liblapack-dev \
	&& rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN pip install --no-cache-dir opencv-python-headless numpy dlib \
	&& mkdir -p /app/src/dlib-data \
	&& curl -fsSL https://dlib.net/files/shape_predictor_68_face_landmarks.dat.bz2 -o /tmp/shape_predictor_68_face_landmarks.dat.bz2 \
	&& bzip2 -d /tmp/shape_predictor_68_face_landmarks.dat.bz2 \
	&& mv /tmp/shape_predictor_68_face_landmarks.dat /app/src/dlib-data/

COPY src/ ./src/

CMD ["python3", "src/challenge.py"]
