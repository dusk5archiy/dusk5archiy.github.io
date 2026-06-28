#import "../_template.typ": page

#show: page.with(title: "Creating QCOW2 Files")

= Creating QCOW2 Files

To create a QCOW2 file, run:

```bash
qemu-img create -f qcow2 /path/to/your.qcow2 20G
```

This creates a 20GB virtual disk image. Replace `/path/to/your.qcow2` with your desired filename and `20G` with the size you need.

*Note: Dynamic Allocation*

QCOW2 files are created with dynamic allocation by default.
This means the file only grows as data is written to it,
rather than pre-allocating the full size upfront.
For example, a 20GB disk might initially occupy only a few MB on your system.

To fully pre-allocate the disk, add the `-o preallocation=full` flag:

```bash
qemu-img create -f qcow2 -o preallocation=full /path/to/your.qcow2 20G
```
