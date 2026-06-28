#import "../_template.typ": page

#show: page.with(title: "Wezterm Installation")

= Targets

- Ubuntu Desktop 26.04

= Installation Steps

+ Add Wezterm APT repo:
  ```bash
    curl -fsSL https://apt.fury.io/wez/gpg.key | sudo gpg --yes --dearmor -o /usr/share/keyrings/wezterm-fury.gpg
    echo 'deb [signed-by=/usr/share/keyrings/wezterm-fury.gpg] https://apt.fury.io/wez/ * *' | sudo tee /etc/apt/sources.list.d/wezterm.list
    sudo chmod 644 /usr/share/keyrings/wezterm-fury.gpg
    sudo apt update
  ```

+ Install Wezterm:
  ```bash
  sudo apt install wezterm
  ```
  If prompted to continue, type `Y` and press Enter.
