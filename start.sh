# python3 -m sglang.launch_server \
#   --model-path Qwen/Qwen2.5-VL-7B-Instruct-AWQ \
#   --host 127.0.0.1 \
#   --port 30000

#export NCCL_DEBUG=INFO
#export CUDA_VISIBLE_DEVICES=0
python3 -m sglang.launch_server \
  --model-path Qwen/Qwen2.5-VL-7B-Instruct-AWQ \
  --host 127.0.0.1 \
  --port 30000 \
  --tp-size 1