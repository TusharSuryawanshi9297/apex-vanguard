# APEX VANGUARD - Formula 1 Performance Experience

A dark, motorsport-inspired, single-page website concept focused on Formula 1 cars, engineering visuals, telemetry-style dashboards, and race-weekend presentation. The interface uses a black-and-red visual system, motion effects, local MP4 footage, and interactive overlays.

> **Project status:** The front-end has been containerized with Docker, and the project owner reports that the Docker container runs successfully. AWS EC2 has also been used for hosting/deployment.

> **Live demo:** [http://18.212.248.187/](http://18.212.248.187/) — deployed on AWS EC2 and reported working by the project owner. The site currently uses HTTP (not HTTPS).

## Project overview

APEX VANGUARD is a front-end showcase experience. It is built with standard web technologies rather than a front-end framework:

- **HTML5** for page structure and content.
- **CSS3** for layout, responsive styling, animation, and visual effects.
- **Vanilla JavaScript** for menus, media playback, modal interactions, scrolling behavior, and simulated dashboard readouts.
- **Docker** for packaging and running the website in a container.
- **AWS EC2** for cloud hosting/deployment.
- **Google Fonts** for the Inter and JetBrains Mono typefaces.

There is no framework, package manager, or third-party JavaScript library referenced by the supplied `index.html` file.

## Main features

- **Hero experience:** full-screen introduction with a looping hero video, animated background grid, motion effects, and speed/RPM-style display.
- **Formula 1 machine showcase:** cards for the McLaren MP4/4, Ferrari F2004, and Red Bull RB19, with video previews and machine-detail modals.
- **Engineering section:** animated engineering-style visualizations, airflow/aerodynamics elements, technical labels, and readouts.
- **Aerodynamic cross-section:** a visual section highlighting front-wing flow, floor/ground effect, and diffuser pressure recovery.
- **Telemetry dashboard:** speed, RPM, throttle, chart-style graphics, and supporting system readouts.
- **Race calendar:** a presentation of six race entries in the page's 2026 calendar section.
- **Interactive UI:** responsive navigation, mobile menu, custom cursor for fine-pointer devices, scroll progress indicator, reveal-on-scroll effects, hover/focus video playback, and modal dialogs.
- **Motion/accessibility considerations:** visible keyboard focus styling and reduced-motion handling are included in the source.

## Important implementation notes

The dashboard is a **visual simulation**, not a live Formula 1 telemetry integration. JavaScript changes selected readouts using generated values at regular intervals. The race calendar is hard-coded in the page and is not fetched from a live schedule API.

The sign-in and ticket forms are also **front-end demonstrations only**. Their submit handlers show browser alerts; the supplied source does not implement user authentication, payment processing, ticket booking, database storage, or a backend API.

## Media assets

The HTML references these local video files. Keep them in the same directory as `index.html` (or update the paths in the HTML):

| File | Usage |
|---|---|
| `car_video_one.mp4` | Hero video; configured to autoplay, loop, and remain muted |
| `car_video_two.mp4` | McLaren MP4/4 preview and detail video |
| `car_video_three.mp4` | Ferrari F2004 preview and detail video |
| `car_video_four.mp4` | Red Bull RB19 preview and detail video |

The videos are expected at runtime. The supplied source file does not contain the binary video assets themselves.

## Run locally

1. Put `index.html` and the four MP4 files listed above in the project directory.
2. Open `index.html` in a modern browser, or serve the directory using a local static web server.
3. Confirm that the browser can load the MP4 files and access Google Fonts if an internet connection is available.

## Docker

The project owner has already created a Docker image and verified that a container runs. The commands below are examples for rebuilding or running the image; adapt the image name and port to match the Dockerfile/image already used in your environment.

### Build (if a Dockerfile is present)

```bash
docker build -t apex-vanguard:latest .
```

### Run

If the web server inside the image listens on container port `80`, a local port mapping could look like this:

```bash
docker run -d \
  --name apex-vanguard \
  --restart unless-stopped \
  -p 8080:80 \
  apex-vanguard:latest
```

Open `http://localhost:8080`. Change `8080:80` if your host/container ports are different.

Useful checks:

```bash
docker ps
docker logs -f apex-vanguard
```

## Public Docker image (Docker Hub)

The public Docker image is available on Docker Hub:

- **Docker Hub repository:** [sherriknight/apex-vanguard](https://hub.docker.com/r/sherriknight/apex-vanguard)
- **Published image:** `sherriknight/apex-vanguard:latest`
- **Published tag:** `latest`

Pull the public image:

```bash
docker pull sherriknight/apex-vanguard:latest
```

Run it locally (the image serves the website through Nginx on container port `80`):

```bash
docker run -d \
  --name apex-vanguard \
  --restart unless-stopped \
  -p 8080:80 \
  sherriknight/apex-vanguard:latest
```

Open `http://localhost:8080` in your browser.

> The Docker image is hosted separately on Docker Hub; this GitHub repository contains the source code and project documentation, not a Docker image archive (`.tar`).

## AWS EC2 deployment

The application is deployed on an AWS EC2 instance and the project owner has confirmed that the public endpoint is working:

- **Live website:** [http://18.212.248.187/](http://18.212.248.187/)
- **Hosting:** AWS EC2
- **Container runtime:** Docker
- **Image source:** [Docker Hub — sherriknight/apex-vanguard](https://hub.docker.com/r/sherriknight/apex-vanguard)

A typical container-based deployment flow using the existing public Docker Hub image is:

1. Launch or use an EC2 instance and install Docker for the instance's operating system.
2. Configure the EC2 security group to allow inbound web traffic on the host port you intend to publish (for example, TCP `80`). Restrict SSH access to your own IP address.
3. Pull the public image from Docker Hub:

```bash
sudo docker pull sherriknight/apex-vanguard:latest
```

4. Run the container. This example assumes the application listens on port `80` inside the container:

```bash
sudo docker run -d \
  --name apex-vanguard \
  --restart unless-stopped \
  -p 80:80 \
  sherriknight/apex-vanguard:latest
```

5. Visit the EC2 instance's public DNS name or public IP address in a browser. Use the actual port and network configuration for your deployment.

The commands above describe a reusable deployment pattern. The exact EC2 operating system, instance size, region, security-group rules, image tag, and container port depend on the environment used for the deployment.

## Suggested repository layout

```text
apex-vanguard/
├── index.html
├── car_video_one.mp4
├── car_video_two.mp4
├── car_video_three.mp4
├── car_video_four.mp4
├── Dockerfile                 # include the Dockerfile used to build your image
├── README.md
└── APEX_VANGUARD_Project_Overview.pdf  # optional project brief for reviewers
```

Check the size of each MP4 before committing. GitHub warns for regular Git files larger than 50 MiB and blocks files larger than 100 MiB; use Git LFS or host oversized media separately and update the video paths. Make sure you have permission to publish all images, videos, fonts, and other media included in the repository or container image.

## Possible future improvements

- Connect telemetry widgets to a real or clearly labelled sample-data service.
- Connect sign-in and ticket flows to a secure backend and proper authentication/payment providers.
- Load the race calendar from a verified data source and display its update date.
- Add automated checks for responsive layouts, accessibility, and media loading.
- Add a deployment workflow to build and publish the Docker image automatically when changes are pushed to GitHub.

## For reviewers

This project demonstrates front-end presentation, animation, responsive UI behavior, browser media handling, JavaScript interactions, Docker-based packaging, and an AWS EC2 deployment workflow. The telemetry, calendar, sign-in, and ticket areas should be assessed as front-end/demo functionality unless they are later connected to real services.
