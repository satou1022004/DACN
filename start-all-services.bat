@echo off
echo Starting all ViePropChain services...
start "Frontend" cmd /k "cd viepropchain && npm start"
timeout /t 3
start "Auth Service" cmd /k "cd database_viepropchain_microservice/services/auth-service && npm start"
timeout /t 2
start "User Service" cmd /k "cd database_viepropchain_microservice/services/user-service && npm start"
timeout /t 2
start "Blockchain Service" cmd /k "cd database_viepropchain_microservice/services/blockchain-service && npm start"
timeout /t 2
start "Marketplace Service" cmd /k "cd database_viepropchain_microservice/services/marketplace-service && npm start"
timeout /t 2
start "IPFS Service" cmd /k "cd database_viepropchain_microservice/services/ipfs-service && npm start"
timeout /t 2
start "Indexer Service" cmd /k "cd database_viepropchain_microservice/services/indexer-service && npm start"
timeout /t 2
start "KYC Service" cmd /k "cd database_viepropchain_microservice/services/kyc-service && npm start"
timeout /t 2
start "Admin Service" cmd /k "cd database_viepropchain_microservice/services/admin-service && npm start"
timeout /t 2
start "API Gateway" cmd /k "cd database_viepropchain_microservice/services/api-gateway && npm start"
echo All services started!
pause