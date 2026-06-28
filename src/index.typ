#import "_template.typ": page

#show: page.with(title: "Home")

#let pages = (
  (
    title: "QEMU Installation",
    href: "/posts/qemu-installation",
  ),
  (
    title: "Creating QCOW2 Files",
    href: "/posts/creating-qcow2-files",
  ),
  (
    title: "Installing Ubuntu using QEMU",
    href: "/posts/installing-ubuntu-using-qemu",
  ),
  (
    title: "Wezterm Installation",
    href: "/posts/wezterm-installation",
  ),
)

#for l in pages [
  - #link(l.href)[#l.title]
]
