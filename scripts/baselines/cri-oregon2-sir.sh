cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset oregon2-sir \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-oregon2-sir.pt \
  --device "$1" \
  --obs_ts 7,15
