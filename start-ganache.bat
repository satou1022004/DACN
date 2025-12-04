@echo off
echo Starting Ganache with existing blockchain data...
ganache --database.dbPath ./viepropchain/ganache-data-dev --accounts 10 --deterministic --host 0.0.0.0 --port 8545
pause