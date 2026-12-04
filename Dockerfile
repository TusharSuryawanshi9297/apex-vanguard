# APEX VANGUARD - static website container
# Place this Dockerfile in the same directory as index.html and the four MP4 files.

FROM nginx:alpine

LABEL org.opencontainers.image.title="APEX VANGUARD"
LABEL org.opencontainers.image.description="Formula 1-inspired performance and engineering showcase website"

# Nginx serves static website files from this directory.
WORKDIR /usr/share/nginx/html

# Remove the default Nginx welcome page.
RUN rm -rf ./*

# Copy the website and its local video assets into the web root.
COPY index.html ./index.html
COPY car_video_one.mp4 ./car_video_one.mp4
COPY car_video_two.mp4 ./car_video_two.mp4
COPY car_video_three.mp4 ./car_video_three.mp4
COPY car_video_four.mp4 ./car_video_four.mp4

# The website is served over HTTP on port 80.
EXPOSE 80

# The official Nginx image already provides the foreground startup command.
