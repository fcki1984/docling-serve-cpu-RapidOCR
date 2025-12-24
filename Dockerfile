# syntax=docker/dockerfile:1

# 建议把 latest 换成具体版本 tag，避免上游变更导致不可复现
FROM quay.io/docling-project/docling-serve-cpu:latest

USER 0

# RapidOCR 的 CPU 推理常用是 onnxruntime 版本
# 如需固定版本：rapidocr_onnxruntime==X.Y.Z
RUN python -m pip install --no-cache-dir rapidocr_onnxruntime

# 切回镜像默认的非 root 用户（docling-serve-cpu 通常是 1001）
USER 1001
