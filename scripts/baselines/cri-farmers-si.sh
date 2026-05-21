cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset farmers-si \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-farmers-si.pt \
  --device "$1" \
  --obs_ts 8,16
