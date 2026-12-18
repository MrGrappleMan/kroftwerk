
| Feature Flag | Recommended Value | Performance Impact |
| :--- | :--- | :--- |
| Prefer Page Rendering Updates near 60fps | Off (Unchecked) | Uncaps non-scroll web animations to run at 120Hz on ProMotion displays |
| GPU Process: Canvas Rendering | On (Checked) | Offloads 2D HTML5 canvas rendering to the dedicated GPU process |
| GPU Process: DOM Rendering | On (Checked) | Uses hardware acceleration for smoother page compositing and DOM updates |
| GPU Process: Media | On (Checked) | Handles audio and video decoding in a separate GPU process for better stability |
| GPU Process: WebGL | On (Checked) | Accelerates 3D graphics rendering and isolates crashes from the main tab |
| WebGPU | On (Checked) | Enables modern low-overhead GPU API for faster 3D rendering and compute tasks |
| Link Prefetch | On (Checked) | Fetches linked pages in the background before you click them for faster navigation |
| Speculation Rules Prefetch | On (Checked) | Uses modern browser hints to pre-render or prefetch likely next pages |
| WebCodecs AV1 Codec | On (Checked) | Improves video playback efficiency and lowers CPU usage on supported streams |
| HTTP/3 | On (Checked) | Reduces connection latency and improves throughput on modern web servers |
