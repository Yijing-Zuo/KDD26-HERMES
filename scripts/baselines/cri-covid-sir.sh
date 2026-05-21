cd "$(dirname "$0")/../.." && PYTHONPATH=. python3 ./baselines/cri.py \
  --dataset covid-sir \
  --seed 123456789 \
  --data_dir input \
  --output output/cri-covid-sir.pt \
  --device "$1" \
  --obs_ts 5,10
