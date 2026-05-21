cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset prost-sir \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-prost-sir.pt \
  --device "$1" \
  --obs_ts 7,15
