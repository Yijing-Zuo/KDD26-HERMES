cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset heb-sir \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-heb-sir.pt \
  --device "$1" \
  --obs_ts 4,9
