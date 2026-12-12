<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

A bus arbiter decides which device (client, e.g. CPU cores, DMA controllers, accelerators etc) gets access to a shared bus/resource when multiple clients request it at the same time.

This is a round-robin bus arbiter with a 4-bit request bus (through ui_in[3:0]). The highest priority is tracked by ptr, which changes to (client just serviced + 1) mod 4 after a request is granted. For example, if ptr = 0 and clients 0 and 2 have active requests (ui_in[0] = 1, ui_in[2] = 1), client 0's request will be granted (uo_out = 8'b00000001). Then, ptr updates to 0+1=1, and the highest priority thus falls to client 1. In the next cycle, since client 1 does not have an active request, client 2's request is granted (uo_out = 8'b00000010), and ptr updates to 2+1=3. If no client requests on a cycle, uo_out is 8'b00000000 and ptr remains unchanged.

This system offers an improvement over fixed-priority arbiters, as fixed-priority arbiters can introduce starvation (low-priority clients are never serviced). However, my current implementation assumes all clients are equal, which is not necessarily the case. Weighted round robin bus arbiters address this issue.

## How to test

Explain how to use your project