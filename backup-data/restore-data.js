#!/usr/bin/env node

/**
 * ViePropChain - Data Restore Script
 * Restores backed up smart contracts, blockchain data, and configurations
 */

const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

class ViePropChainRestore {
  constructor() {
    this.rootPath = path.resolve(__dirname, '..');
    this.backupDir = __dirname;
  }

  async restoreAll() {
    console.log('🔄 Starting ViePropChain data restoration...');
    
    try {
      this.restoreSmartContracts();
      this.restoreBlockchainData();
      this.restoreConfigurations();
      this.restoreDatabaseSchema();
      this.restoreScripts();
      
      console.log('\n✅ All data restored successfully!');
      console.log('\n📋 Next steps:');
      console.log('1. Install dependencies: npm run install-all');
      console.log('2. Configure environment variables');
      console.log('3. Start Ganache with restored data');
      console.log('4. Start all services: npm run dev');
      
    } catch (error) {
      console.error('❌ Restore failed:', error.message);
      process.exit(1);
    }
  }

  restoreSmartContracts() {
    console.log('\n📄 Restoring Smart Contract data...');
    
    const contractsBackupDir = path.join(this.backupDir, 'smart-contracts');
    if (!fs.existsSync(contractsBackupDir)) {
      console.log('  ⚠️  Smart contracts backup not found');
      return;
    }

    // Restore deployment data
    this.restoreFile(
      path.join(contractsBackupDir, 'database_viepropchain_microservice_shared_contracts_deployment-development.json'),
      path.join(this.rootPath, 'database_viepropchain_microservice/shared/contracts/deployment-development.json')
    );

    // Restore contract ABIs
    this.restoreFile(
      path.join(contractsBackupDir, 'database_viepropchain_microservice_services_blockchain-service_contract-abi.json'),
      path.join(this.rootPath, 'database_viepropchain_microservice/services/blockchain-service/contract-abi.json')
    );

    this.restoreFile(
      path.join(contractsBackupDir, 'database_viepropchain_microservice_services_indexer-service_contract-abi.json'),
      path.join(this.rootPath, 'database_viepropchain_microservice/services/indexer-service/contract-abi.json')
    );

    // Restore build artifacts
    this.restoreDirectory(
      path.join(contractsBackupDir, 'viepropchain_build_contracts'),
      path.join(this.rootPath, 'viepropchain/build/contracts')
    );

    this.restoreDirectory(
      path.join(contractsBackupDir, 'viepropchain_artifacts'),
      path.join(this.rootPath, 'viepropchain/artifacts')
    );

    console.log('  ✅ Smart contracts restored');
  }

  restoreBlockchainData() {
    console.log('\n🔗 Restoring Ganache blockchain data...');
    
    const blockchainBackupDir = path.join(this.backupDir, 'blockchain-data');
    const ganacheDataPath = path.join(this.rootPath, 'viepropchain/ganache-data-dev');
    
    if (fs.existsSync(blockchainBackupDir)) {
      this.restoreDirectory(blockchainBackupDir, ganacheDataPath);
      console.log('  ✅ Blockchain data restored');
    } else {
      console.log('  ⚠️  Blockchain data backup not found');
    }
  }

  restoreConfigurations() {
    console.log('\n⚙️  Restoring configurations...');
    
    const configBackupDir = path.join(this.backupDir, 'configurations');
    if (!fs.existsSync(configBackupDir)) {
      console.log('  ⚠️  Configuration backup not found');
      return;
    }

    const configs = {
      'truffle-config.js': 'viepropchain/truffle-config.js',
      'contracts.json': 'viepropchain/backend/contracts.json'
    };

    Object.entries(configs).forEach(([fileName, targetPath]) => {
      this.restoreFile(
        path.join(configBackupDir, fileName),
        path.join(this.rootPath, targetPath)
      );
    });

    console.log('  ✅ Configurations restored');
  }

  restoreDatabaseSchema() {
    console.log('\n🗃️  Restoring database schema...');
    
    const dbBackupDir = path.join(this.backupDir, 'database-schema');
    if (!fs.existsSync(dbBackupDir)) {
      console.log('  ⚠️  Database schema backup not found');
      return;
    }

    // Restore shared models
    this.restoreDirectory(
      path.join(dbBackupDir, 'database_viepropchain_microservice_shared_models'),
      path.join(this.rootPath, 'database_viepropchain_microservice/shared/models')
    );

    console.log('  ✅ Database schema restored');
  }

  restoreScripts() {
    console.log('\n📝 Restoring scripts...');
    
    const scriptBackupDir = path.join(this.backupDir, 'scripts');
    if (!fs.existsSync(scriptBackupDir)) {
      console.log('  ⚠️  Scripts backup not found');
      return;
    }

    const scripts = {
      'verify-deployment.js': 'viepropchain/verify-deployment.js',
      'get-admin-address.js': 'viepropchain/get-admin-address.js',
      'check-contract.js': 'database_viepropchain_microservice/check-contract.js',
      'generate-wallet-signature.js': 'database_viepropchain_microservice/generate-wallet-signature.js',
      'run.js': 'run.js'
    };

    Object.entries(scripts).forEach(([fileName, targetPath]) => {
      this.restoreFile(
        path.join(scriptBackupDir, fileName),
        path.join(this.rootPath, targetPath)
      );
    });

    console.log('  ✅ Scripts restored');
  }

  restoreFile(sourcePath, targetPath) {
    if (fs.existsSync(sourcePath)) {
      const targetDir = path.dirname(targetPath);
      if (!fs.existsSync(targetDir)) {
        fs.mkdirSync(targetDir, { recursive: true });
      }
      fs.copyFileSync(sourcePath, targetPath);
      console.log(`    ✅ Restored: ${path.basename(targetPath)}`);
    }
  }

  restoreDirectory(sourcePath, targetPath) {
    if (fs.existsSync(sourcePath)) {
      if (!fs.existsSync(targetPath)) {
        fs.mkdirSync(targetPath, { recursive: true });
      }
      
      const items = fs.readdirSync(sourcePath);
      items.forEach(item => {
        const sourceItem = path.join(sourcePath, item);
        const targetItem = path.join(targetPath, item);
        
        if (fs.statSync(sourceItem).isDirectory()) {
          this.restoreDirectory(sourceItem, targetItem);
        } else {
          fs.copyFileSync(sourceItem, targetItem);
        }
      });
    }
  }
}

// Run restore if called directly
if (require.main === module) {
  const restore = new ViePropChainRestore();
  restore.restoreAll().catch(console.error);
}

module.exports = ViePropChainRestore;
