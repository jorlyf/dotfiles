```
sudo nix-shell -p 'python3.withPackages (ps: with ps; [ pyusb crcmod crccheck pycryptodome numpy opencv4 python-periphery ])' --run "env PYTHONPATH=/tmp/stubs python provisioning/provision.py --write --combined"
```

Создать отпечаток пальца:

```
sudo fprintd-enroll -f right-index-finger "$USER"
```
