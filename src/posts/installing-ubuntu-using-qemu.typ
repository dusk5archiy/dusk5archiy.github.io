#import "../_template.typ": page

#show: page.with(title: "Installing Ubuntu using QEMU")

= Prerequisites

Before starting, ensure you have:

- An Ubuntu machine. In this tutorial, Ubuntu 26.04 is targeted.
- QEMU installed. Tutorial: #link("/posts/qemu-installation")[How to install QEMU].
- An Ubuntu ISO file. To get one, please visit #link("https://releases.ubuntu.com/")

= Installing Ubuntu using QEMU

== Creating media to store Ubuntu

Select one of these media to install:

- QCOW2 files. Tutorial: #link("/posts/creating-qcow2-files")[How to create QCOW2 files]. \
  Assume that `/path/to/your.qcow2` is your disk image filename.
- A storage device, of which name is `/dev/sd` followed by a lowercase character,
  but we assume that `/your/device` is the name your target device.

== Booting ISO

```bash
sudo qemu-system-x86_64 \
  -accel kvm \
  -cpu host \
  -m 6G \
  -smp 6 \
  -cdrom "/path/to/your/ubuntu-XX.XX-desktop-amd64.iso" \
  -drive file=...,format=... \
  -boot d \
  -usb -device usb-mouse -device usb-kbd
```
- Replace `"-drive file=...,format=..."` with:
  - `-drive file="/path/to/your.qcow2",format=qcow2` for QCOW2 files.
  - `-drive file=/your/device,format=raw` for storage devices.

- `/path/to/your/ubuntu-XX.XX-desktop-amd64.iso`: Replaced with the actual path to your ISO.
- `-m 6G`: Allocates 6GB of RAM to the virtual machine. Adjust this value based on your system's available memory.
- `-smp 6`: Allocates 6 CPU cores to the virtual machine. Adjust this number based on your system's available cores.
