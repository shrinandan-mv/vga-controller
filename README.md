# VGA Controller Using Verilog

## Overview

A VGA sync signal generator implemented in Verilog, driving an HDMI output through a VGA-to-HDMI converter core. The design generates the horizontal and vertical timing signals (hsync, vsync) and pixel coordinates needed to display an active video region on screen, targeting a 640x480 @ 60Hz timing standard.

## How It Works

1. **Horizontal Counter** – Counts pixel clock cycles across each scan line (0–799), producing the horizontal sync timing and signaling the vertical counter to advance at the end of each line.
2. **Vertical Counter** – Counts scan lines per frame (0–524), producing the vertical sync timing.
3. **VGA Sync** – Combines both counters to generate `hsync`, `vsync`, and a `video_active` signal marking the visible display region, along with the current pixel's (x, y) coordinates.
4. **Top Module** – Instantiates a clocking wizard to derive the required pixel clocks, feeds the sync generator, and passes color + sync signals into an HDMI transmitter core for output over HDMI.

## Repository Structure

```
src/            # Synthesizable design modules
sim/             # Testbenches for simulation
constraints/    # Pin and timing constraints (.xdc)
```

## Hardware / Tools

- Target: Xilinx FPGA (Vivado project)
- External IP used: Clocking Wizard (`clk_wiz_0`), HDMI Transmitter (`hdmi_tx_0`) — not included in this repo, generated via Vivado IP catalog

## Demo

*(Add a photo or video of the output display here)*