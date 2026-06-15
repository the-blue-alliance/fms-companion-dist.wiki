## Before The Event

You will need to bring with you:
 - TBA Trusted API Keys for your event, which [you can request here](https://www.thebluealliance.com/request/apiwrite)
 - If your event is using FMS Cloud Sync, your FTA will have received the notepad token along with the event PIN. If you don't have a notepad token, reach out to FRC Support
 - If your event is using Nexus AutoQueue, you'll need a Nexus API key. These can be generated automatically from the companion (if internet is available), otherwise follow [the instructions](https://github.com/the-blue-alliance/fms-companion-dist/wiki/Nexus-AutoQueue) before the event and bring the keys with you
 - If your event will not have Internet access, follow the "Offline Setup" steps below, and bring the files with you on a USB drive

### Before The Event: Offline Setup

_if you will not have internet access at your event, you'll need to download the container images beforehand and bring them with you_

 1. Download and extract the latest release source code from the [releases page](https://github.com/the-blue-alliance/fms-companion-dist/releases) (under the "Assets" drop down)
 2. Download the `tba-offseason-companion-image-linux-amd64.tar` release artifact, as well. (If you have an Apple Silicon Mac, download  `tba-offseason-companion-image-linux-arm64.tar` instead)
 3. Optionally, download the `tba-offseason-companion-wiki.zip` release artifact, if you would like to bring a local copy of the documentation
 4. Copy these files onto a flash drive and bring it with you to the event

## At The Event: Container Setup

_Depending on your internet availability, choose the corresponding instructions below. If you are running the Companion on a non-Windows machine, or prefer to set up the containers manually, there are more detailed steps at the bottom of this page._

### With Internet (Automatic)

 1. Download and extract the latest release source code from the [releases page](https://github.com/the-blue-alliance/fms-companion-dist/releases) (under the "Assets" drop down)
 2. Navigate to the extracted directory in Windows Explorer and run `start-docker.bat`

### Without Internet (Automatic)

1. Copy the files you downloaded before the event from your USB drive onto the FTA Toughbook
2. Ensure you have extracted the latest release source code from this repository
3. Navigate to the extracted directory in Windows Explorer and run `offline-install.bat`. You will need to select the location of the downloaded container archive.

## Companion Application Setup

The web UI will be available on the Toughbook at http://localhost:6001

*Protip: You can get the IP Address of the Toughbook by running `ipconfig` in PowerShell. Then, you can navigate to `http://${TOUGHBOOK_IP}:6001` from the field server, if you'd like the Scorekeeper to operate the Companion*

## Authentication

On the main page of the companion, you will need to enter:
 - your TBA Trusted API Key & Secret
 - the event code used in FMS and the notepad token. If you created the event DB on FMS, then you can use `FTANOAPISYNC` as the token.

_note:_ If you are using "legacy" FMS Auth instead of the Notepad token, then put the username in the Event Code field, and your API key in the "Notepad Token" field.

## Manual Container Setup

_If the automatic setup steps above don't work, or if you are planning to run the Companion on a non-windows platform, here are the steps_

### With Internet (Manual)

 1. Download and extract the latest release source code from the [releases page](https://github.com/the-blue-alliance/fms-companion-dist/releases) (under the "Assets" drop down)
 2. Open the Docker Desktop application to initialize Docker (or ensure Docker is running on your system, however that works)
 3. Open a Powershell terminal and navigate to that directory
 4. Run `docker-compose up` to launch the Companion and navigate to http://localhost:6001

### Without Internet (Manual)

 1. Copy the files you downloaded before the event from your USB drive onto the FTA Toughbook
 2. Open the Docker Desktop application to initialize Docker (or ensure Docker is running on your system, however that works)
 3. Open a Powershell terminal and navigate to the location where you copied the files
 4. Run `docker load --input .\tba-offseason-companion-image.tar`
 5. Run `docker-compose up` to launch the Companion and navigate to http://localhost:6001