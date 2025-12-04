#!/usr/bin/env node

/**
 * ViePropChain - Important Data Backup Script
 * Backs up critical data including smart contracts, blockchain state, and NFT data
 */

const fs = require("fs");
const path = require("path");
const { execSync } = require("child_process");

class ViePropChainBackup {
  constructor() {
    this.rootPath = __dirname;
    this.backupDir = path.join(this.rootPath, "backup-data");
    this.timestamp = new Date().toISOString().replace(/[:.]/g, "-");
  }

  // Tạo thư mục backup
  createBackupDir() {
    if (!fs.existsSync(this.backupDir)) {
      fs.mkdirSync(this.backupDir, { recursive: true });
    }
    console.log(`✅ Backup directory created: ${this.backupDir}`);
  }

  // Backup Smart Contract Data
  backupSmartContracts() {
    console.log("\n📄 Backing up Smart Contract data...");

    const contractPaths = [
      // Deployment data
      "database_viepropchain_microservice/shared/contracts/deployment-development.json",

      // Contract ABIs
      "database_viepropchain_microservice/services/blockchain-service/contract-abi.json",
      "database_viepropchain_microservice/services/indexer-service/contract-abi.json",

      // Build artifacts
      "viepropchain/build/contracts",
      "viepropchain/artifacts",

      // Contract source files
      "viepropchain/contracts",

      // Migration files
      "viepropchain/migrations",
    ];

    const contractBackupDir = path.join(this.backupDir, "smart-contracts");
    if (!fs.existsSync(contractBackupDir)) {
      fs.mkdirSync(contractBackupDir, { recursive: true });
    }

    contractPaths.forEach((contractPath) => {
      const fullPath = path.join(this.rootPath, contractPath);
      if (fs.existsSync(fullPath)) {
        const relativePath = contractPath.replace(/\//g, "_");
        const backupPath = path.join(contractBackupDir, relativePath);

        if (fs.statSync(fullPath).isDirectory()) {
          this.copyDirectory(fullPath, backupPath);
        } else {
          this.copyFile(fullPath, backupPath);
        }
        console.log(`  ✅ Backed up: ${contractPath}`);
      } else {
        console.log(`  ⚠️  Not found: ${contractPath}`);
      }
    });
  }

  // Backup Ganache Blockchain Data
  backupBlockchainData() {
    console.log("\n🔗 Backing up Ganache blockchain data...");

    const ganacheDataPath = path.join(
      this.rootPath,
      "viepropchain/ganache-data-dev"
    );
    if (fs.existsSync(ganacheDataPath)) {
      const blockchainBackupDir = path.join(this.backupDir, "blockchain-data");
      this.copyDirectory(ganacheDataPath, blockchainBackupDir);
      console.log(`  ✅ Ganache data backed up to: ${blockchainBackupDir}`);
    } else {
      console.log("  ⚠️  Ganache data directory not found");
    }
  }

  // Backup Configuration Files
  backupConfigurations() {
    console.log("\n⚙️  Backing up configuration files...");

    const configPaths = [
      "viepropchain/truffle-config.js",
      "viepropchain/package.json",
      "database_viepropchain_microservice/package.json",
      "viepropchain/backend/contracts.json",
    ];

    const configBackupDir = path.join(this.backupDir, "configurations");
    if (!fs.existsSync(configBackupDir)) {
      fs.mkdirSync(configBackupDir, { recursive: true });
    }

    configPaths.forEach((configPath) => {
      const fullPath = path.join(this.rootPath, configPath);
      if (fs.existsSync(fullPath)) {
        const fileName = path.basename(configPath);
        const backupPath = path.join(configBackupDir, fileName);
        this.copyFile(fullPath, backupPath);
        console.log(`  ✅ Backed up: ${configPath}`);
      }
    });
  }

  // Backup Database Schema & Models
  backupDatabaseSchema() {
    console.log("\n🗃️  Backing up database schema...");

    const dbPaths = [
      "database_viepropchain_microservice/shared/models",
      "database_viepropchain_microservice/services/user-service/src/models",
      "database_viepropchain_microservice/services/marketplace-service/src/models",
      "database_viepropchain_microservice/services/kyc-service/src/models",
    ];

    const dbBackupDir = path.join(this.backupDir, "database-schema");
    if (!fs.existsSync(dbBackupDir)) {
      fs.mkdirSync(dbBackupDir, { recursive: true });
    }

    dbPaths.forEach((dbPath) => {
      const fullPath = path.join(this.rootPath, dbPath);
      if (fs.existsSync(fullPath)) {
        const relativePath = dbPath.replace(/\//g, "_");
        const backupPath = path.join(dbBackupDir, relativePath);
        this.copyDirectory(fullPath, backupPath);
        console.log(`  ✅ Backed up: ${dbPath}`);
      }
    });
  }

  // Backup Important Scripts
  backupScripts() {
    console.log("\n📝 Backing up important scripts...");

    const scriptPaths = [
      "viepropchain/verify-deployment.js",
      "viepropchain/get-admin-address.js",
      "database_viepropchain_microservice/check-contract.js",
      "database_viepropchain_microservice/generate-wallet-signature.js",
      "run.js",
    ];

    const scriptBackupDir = path.join(this.backupDir, "scripts");
    if (!fs.existsSync(scriptBackupDir)) {
      fs.mkdirSync(scriptBackupDir, { recursive: true });
    }

    scriptPaths.forEach((scriptPath) => {
      const fullPath = path.join(this.rootPath, scriptPath);
      if (fs.existsSync(fullPath)) {
        const fileName = path.basename(scriptPath);
        const backupPath = path.join(scriptBackupDir, fileName);
        this.copyFile(fullPath, backupPath);
        console.log(`  ✅ Backed up: ${scriptPath}`);
      }
    });
  }

  // Create restore script
  createRestoreScript() {
    console.log("\n🔄 Creating restore script...");

    const restoreScript = `#!/usr/bin/env node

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
      
      console.log('\\n✅ All data restored successfully!');
      console.log('\\n📋 Next steps:');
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
    console.log('\\n📄 Restoring Smart Contract data...');
    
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
    console.log('\\n🔗 Restoring Ganache blockchain data...');
    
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
    console.log('\\n⚙️  Restoring configurations...');
    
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
    console.log('\\n🗃️  Restoring database schema...');
    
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
    console.log('\\n📝 Restoring scripts...');
    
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
      console.log(\`    ✅ Restored: \${path.basename(targetPath)}\`);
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
`;

    const restoreScriptPath = path.join(this.backupDir, "restore-data.js");
    fs.writeFileSync(restoreScriptPath, restoreScript);
    console.log(`  ✅ Restore script created: ${restoreScriptPath}`);
  }

  // Create backup manifest
  createBackupManifest() {
    console.log("\n📋 Creating backup manifest...");

    const manifest = {
      created: new Date().toISOString(),
      version: "1.0.0",
      description: "ViePropChain Complete Data Backup",
      includes: [
        "Smart contract deployment data",
        "Contract ABIs and artifacts",
        "Ganache blockchain data with existing NFTs",
        "Database schema and models",
        "Configuration files",
        "Important scripts",
      ],
      restoration: {
        steps: [
          "1. Run 'node restore-data.js' in the backup directory",
          "2. Install dependencies with 'npm run install-all'",
          "3. Configure environment variables (.env files)",
          "4. Start Ganache with: 'ganache --database.dbPath ./viepropchain/ganache-data-dev'",
          "5. Start all services with: 'npm run dev'",
        ],
      },
      structure: {
        "smart-contracts/": "Contract deployments, ABIs, and build artifacts",
        "blockchain-data/": "Complete Ganache blockchain state",
        "configurations/": "Truffle config and package.json files",
        "database-schema/": "MongoDB models and schema definitions",
        "scripts/": "Deployment and utility scripts",
        "restore-data.js": "Automated restoration script",
      },
    };

    const manifestPath = path.join(this.backupDir, "backup-manifest.json");
    fs.writeFileSync(manifestPath, JSON.stringify(manifest, null, 2));
    console.log(`  ✅ Backup manifest created: ${manifestPath}`);
  }

  // Helper methods
  copyFile(sourcePath, targetPath) {
    const targetDir = path.dirname(targetPath);
    if (!fs.existsSync(targetDir)) {
      fs.mkdirSync(targetDir, { recursive: true });
    }
    fs.copyFileSync(sourcePath, targetPath);
  }

  copyDirectory(sourcePath, targetPath) {
    if (!fs.existsSync(targetPath)) {
      fs.mkdirSync(targetPath, { recursive: true });
    }

    const items = fs.readdirSync(sourcePath);
    items.forEach((item) => {
      const sourceItem = path.join(sourcePath, item);
      const targetItem = path.join(targetPath, item);

      if (fs.statSync(sourceItem).isDirectory()) {
        this.copyDirectory(sourceItem, targetItem);
      } else {
        fs.copyFileSync(sourceItem, targetItem);
      }
    });
  }

  // Main backup process
  async backup() {
    console.log("📦 Starting ViePropChain Important Data Backup...");
    console.log(`📅 Backup timestamp: ${this.timestamp}`);

    try {
      this.createBackupDir();
      this.backupSmartContracts();
      this.backupBlockchainData();
      this.backupConfigurations();
      this.backupDatabaseSchema();
      this.backupScripts();
      this.createRestoreScript();
      this.createBackupManifest();

      console.log("\n✅ Backup completed successfully!");
      console.log(`📁 Backup location: ${this.backupDir}`);
      console.log("\n📋 To share this project:");
      console.log("1. Copy the backup-data folder");
      console.log("2. Share deployment guide and environment templates");
      console.log(
        "3. Recipients can run restore-data.js to restore everything"
      );
    } catch (error) {
      console.error("❌ Backup failed:", error.message);
      process.exit(1);
    }
  }
}

// Run backup if called directly
if (require.main === module) {
  const backup = new ViePropChainBackup();
  backup.backup().catch(console.error);
}

module.exports = ViePropChainBackup;
