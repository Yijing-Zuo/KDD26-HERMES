cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset pol-si \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-pol-si.pt \
  --device "$1" \
  --obs_ts 20,40
