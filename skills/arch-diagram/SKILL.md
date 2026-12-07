---
name: arch-diagram
description: Draw a system or cloud architecture diagram as a PNG with the official AWS, GCP, Azure, or Kubernetes icons, from a short Python script. Use when the user asks for an architecture diagram, a reference architecture, or a picture of how services connect. For sequence, state, or flow charts use Mermaid instead.
---

# Architecture diagram

Write a Python script with the `diagrams` library (it ships the cloud vendors' icon sets and lays the graph out with Graphviz), run it, and open the PNG before you hand it over. `example.py` in this folder is a working 30-line AWS diagram: copy its shape.

## Setup

Check `dot -V` and `python3 -c "import diagrams"`. If either fails, install Graphviz with the machine's package manager and `pip install diagrams` into a virtual environment. Ask before installing anything system-wide on this machine.

## Rules that came from rendering one

- Look up icon class names, don't guess them: `python3 -c "import diagrams.aws.compute as m; print([n for n in dir(m) if n[0].isupper()])"`. A wrong name is an ImportError, and the names differ from the service names (`ELB`, `ES`, `FsxForLustre`).
- Set `graph_attr={"splines": "spline", "nodesep": "1.2", "ranksep": "1.4"}`. With `"ortho"` some arrows render detached from their node.
- Start every node label with `\n`. Without the blank first line, the label's first line touches the icon.
- Put a step number at the start of the label ("2  Amazon EC2"). The library has no callout badge.
- Group with `Cluster(..., graph_attr={"style": "dashed"})`. Use `Edge(dir="both")` for a two-way arrow.
- `direction="LR"` for a request flow, `"TB"` for layers. Past about 15 nodes, split into two diagrams: Graphviz picks the positions and a crowded graph gets crossed arrows.

## Done

The PNG opens, every label is readable, no arrow is detached, and the `.py` is saved beside the `.png` so a teammate can change it. Say which parts of the diagram come from the code or a doc you read and which are your assumption.
