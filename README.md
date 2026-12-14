# BlueWatch Home Assistant add-on

Wraps [PolarPatch/BlueWatch](https://github.com/PolarPatch/BlueWatch) (MIT) v2.1.0 as a Home Assistant OS add-on.

- Bluetooth only: LAN mDNS sweep and rtl_433 are off.
- Scans one dedicated adapter (option `adapter`, default `hci1`) so HA's own Bluetooth adapter is untouched.
  Set HA's Bluetooth integration to ignore that adapter.
- Dashboard on port 8642. Create the BlueWatch login immediately after first start.

Upstream is pinned by commit in `bluewatch/Dockerfile`; bump it deliberately.
