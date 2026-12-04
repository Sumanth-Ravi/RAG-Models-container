
FROM ghcr.io/ggml-org/llama.cpp:server-cuda

EXPOSE 8080

ENTRYPOINT ["/app/llama-server"]

CMD [
  "--host", "0.0.0.0",
  "--port", "8080",
  "--hf-repo", "mradermacher/TinyLlama-1.1B-GGUF",
  "--hf-file", "TinyLlama-1.1B.Q4_K_M.gguf",
  "--n-gpu-layers", "99",
  "--ctx-size", "2048"
]
