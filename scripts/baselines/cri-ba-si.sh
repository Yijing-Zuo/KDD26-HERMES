cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset ba-si \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-ba-si.pt \
  --device "$1" \
  --obs_ts 5,10
