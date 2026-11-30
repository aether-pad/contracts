#!/usr/bin/env bash
# Real receipts for launches, on a throwaway local anvil. Nothing here can reach a network: it starts its own anvil on
# 127.0.0.1, uses anvil's own throwaway account 0, and the script refuses any chain id but 31337.
# Usage: script/local-gas.sh            (Uniswap v4 build)
#        FOUNDRY_PROFILE=infinity script/local-gas.sh
set -euo pipefail
cd "$(dirname "$0")/.."
PORT=${PORT:-8599}
RPC=http://127.0.0.1:$PORT
ME=0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
PROFILE=${FOUNDRY_PROFILE:-default}
if [ "$PROFILE" = infinity ]; then MANAGER=0xa0FfB9c1CE1Fe56963B0321B32E7A0302114058b; else MANAGER=0x8366a39CC670B4001A1121B8F6A443A643e40951; fi
anvil --port "$PORT" --host 127.0.0.1 --chain-id 31337 --hardfork cancun --silent --gas-limit 60000000 --code-size-limit 100000 --config-out .local-anvil.json &
ANVIL=$!
trap 'kill $ANVIL 2>/dev/null || true; rm -f .local-gas-token .local-gas-router .local-anvil.json' EXIT
for _ in $(seq 1 50); do cast chain-id --rpc-url "$RPC" >/dev/null 2>&1 && break; sleep 0.1; done
# anvil's own throwaway account 0, read from the file anvil writes at start
KEY=$(python3 -c "import json;print(json.load(open('.local-anvil.json'))['private_keys'][0])")
pad() { printf '0x%064s' "${1#0x}" | tr ' ' 0; }
if [ "$PROFILE" = infinity ]; then
  VAULT=0x238a358808379702088667322f80aC48bAd5e6c4
  cast rpc anvil_setCode "$VAULT" "$(tr -d '\n ' < test/fixtures/Vault.bsc.hex)" --rpc-url "$RPC" >/dev/null
  cast rpc anvil_setCode "$MANAGER" "$(tr -d '\n ' < test/fixtures/CLPoolManager.bsc.hex)" --rpc-url "$RPC" >/dev/null
  cast rpc anvil_setStorageAt "$VAULT" 0x3 "$(pad "$ME")" --rpc-url "$RPC" >/dev/null
  cast rpc anvil_setStorageAt "$MANAGER" 0x0 "$(pad "$ME")" --rpc-url "$RPC" >/dev/null
  cast send "$VAULT" 'registerApp(address)' "$MANAGER" --private-key "$KEY" --rpc-url "$RPC" >/dev/null
else
  cast rpc anvil_setCode "$MANAGER" "$(tr -d '\n ' < test/fixtures/PoolManager.robinhood.hex)" --rpc-url "$RPC" >/dev/null
fi
LOCAL_KEY=$KEY LOCAL_POOL_MANAGER=$MANAGER forge script script/LocalGas.s.sol --rpc-url "$RPC" --broadcast --slow --skip-simulation --gas-estimate-multiplier 200 -q >/dev/null 2>&1 || \
LOCAL_KEY=$KEY LOCAL_POOL_MANAGER=$MANAGER forge script script/LocalGas.s.sol --rpc-url "$RPC" --broadcast --slow --gas-estimate-multiplier 200 >/dev/null
python3 - "$PROFILE" "$RPC" "$ME" <<'PY'
import json,subprocess,sys
profile,rpc,me=sys.argv[1:4]
run=json.load(open('broadcast/LocalGas.s.sol/31337/run-latest.json'))
pairs=list(zip(run['transactions'],run['receipts']))
launches=[(t,r) for t,r in pairs if (t.get('function') or '').startswith('launch(')]
names=['launch','launch_withFirstBuy','launch_withFirstBuy_buybackType','launch_worstCase']
assert all(int(r['status'],16)==1 for t,r in launches)
out={}
for n,(t,r) in zip(names,launches):
    tx=t['transaction']
    # eth_estimateGas: the gas limit the same call needs now, 63/64 rule included. That, not gasUsed, must fit a block.
    limit=subprocess.check_output(['cast','estimate','--rpc-url',rpc,'--from',me,'--value',str(int(tx.get('value','0x0'),16)),tx['to'],tx.get('input') or tx.get('data')],text=True).strip()
    out[n]={'gasUsed':int(r['gasUsed'],16),'gasLimitNeeded':int(limit)}
print(json.dumps(out,indent=2))
json.dump(out,open(f'snapshots/local-gas-{profile}.json','w'),indent=2)
PY
