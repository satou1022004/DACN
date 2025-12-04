#!/usr/bin/env node

/**
 * ViePropChain - Quick Setup Script
 * Tự động setup toàn bộ dự án trên máy mới với dữ liệu đã backup
 */

const fs = require("fs");
const path = require("path");
const { execSync } = require("child_process");

class QuickSetup {
  constructor() {
    this.rootPath = __dirname;
    this.isWindows = process.platform === "win32";
  }

  log(message) {
    console.log(`[SETUP] ${message}`);
  }

  error(message) {
    console.error(`[ERROR] ${message}`);
  }

  // Kiểm tra dependencies
  checkPrerequisites() {
    this.log("🔍 Checking prerequisites...");

    const requirements = [
      { command: "node --version", name: "Node.js" },
      { command: "npm --version", name: "NPM" },
      { command: "ganache --version", name: "Ganache CLI", optional: true },
    ];

    requirements.forEach((req) => {
      try {
        const version = execSync(req.command, { encoding: "utf8" }).trim();
        this.log(`✅ ${req.name}: ${version}`);
      } catch (error) {
        if (req.optional) {
          this.log(`⚠️  ${req.name}: Not installed (will install globally)`);
          if (req.name === "Ganache CLI") {
            this.installGanache();
          }
        } else {
          this.error(`❌ ${req.name}: Not found. Please install it first.`);
          process.exit(1);
        }
      }
    });
  }

  // Cài đặt Ganache nếu chưa có
  installGanache() {
    try {
      this.log("📦 Installing Ganache CLI globally...");
      execSync("npm install -g ganache", { stdio: "inherit" });
      this.log("✅ Ganache CLI installed successfully");
    } catch (error) {
      this.error(
        "Failed to install Ganache CLI. Please install manually: npm install -g ganache"
      );
    }
  }

  // Cài đặt tất cả dependencies
  installDependencies() {
    this.log("📦 Installing all dependencies...");

    const packages = [
      { path: ".", name: "Main project" },
      { path: "viepropchain", name: "Frontend" },
      {
        path: "database_viepropchain_microservice",
        name: "Microservices root",
      },
      {
        path: "database_viepropchain_microservice/services/auth-service",
        name: "Auth Service",
      },
      {
        path: "database_viepropchain_microservice/services/user-service",
        name: "User Service",
      },
      {
        path: "database_viepropchain_microservice/services/blockchain-service",
        name: "Blockchain Service",
      },
      {
        path: "database_viepropchain_microservice/services/marketplace-service",
        name: "Marketplace Service",
      },
      {
        path: "database_viepropchain_microservice/services/ipfs-service",
        name: "IPFS Service",
      },
      {
        path: "database_viepropchain_microservice/services/indexer-service",
        name: "Indexer Service",
      },
      {
        path: "database_viepropchain_microservice/services/kyc-service",
        name: "KYC Service",
      },
      {
        path: "database_viepropchain_microservice/services/admin-service",
        name: "Admin Service",
      },
      {
        path: "database_viepropchain_microservice/services/api-gateway",
        name: "API Gateway",
      },
    ];

    packages.forEach((pkg) => {
      const packageJsonPath = path.join(
        this.rootPath,
        pkg.path,
        "package.json"
      );
      if (fs.existsSync(packageJsonPath)) {
        this.log(`📦 Installing ${pkg.name}...`);
        try {
          process.chdir(path.join(this.rootPath, pkg.path));
          execSync("npm install", { stdio: "inherit" });
          this.log(`✅ ${pkg.name} dependencies installed`);
        } catch (error) {
          this.error(`Failed to install ${pkg.name}: ${error.message}`);
        }
      } else {
        this.log(`⚠️  Skipping ${pkg.name} (no package.json found)`);
      }
    });

    // Quay về thư mục gốc
    process.chdir(this.rootPath);
  }

  // Restore dữ liệu từ backup
  restoreBackupData() {
    this.log("🔄 Restoring backup data...");

    const backupDir = path.join(this.rootPath, "backup-data");
    if (fs.existsSync(backupDir)) {
      const restoreScript = path.join(backupDir, "restore-data.js");
      if (fs.existsSync(restoreScript)) {
        try {
          process.chdir(backupDir);
          execSync("node restore-data.js", { stdio: "inherit" });
          this.log("✅ Backup data restored successfully");
          process.chdir(this.rootPath);
        } catch (error) {
          this.error(`Failed to restore backup: ${error.message}`);
        }
      } else {
        this.log("⚠️  Restore script not found in backup-data");
      }
    } else {
      this.log("⚠️  No backup-data folder found, skipping restore");
    }
  }

  // Kiểm tra và khởi động MongoDB
  checkMongoDB() {
    this.log("🗃️  Checking MongoDB...");

    try {
      // Thử kết nối MongoDB
      execSync('mongosh --eval "db.runCommand({ping: 1})" --quiet', {
        stdio: "pipe",
      });
      this.log("✅ MongoDB is running");
    } catch (error) {
      this.log(
        "⚠️  MongoDB not detected. Please make sure MongoDB is installed and running."
      );
      this.log("   - Download: https://www.mongodb.com/try/download/community");
      this.log("   - Or use MongoDB Atlas cloud service");
    }
  }

  // Tạo script khởi động nhanh
  createStartScripts() {
    this.log("📝 Creating quick start scripts...");

    // Script khởi động Ganache với dữ liệu có sẵn
    const ganacheScript = this.isWindows
      ? `@echo off
echo Starting Ganache with existing blockchain data...
ganache --database.dbPath ./viepropchain/ganache-data-dev --accounts 10 --deterministic --host 0.0.0.0 --port 8545
pause`
      : `#!/bin/bash
echo "Starting Ganache with existing blockchain data..."
ganache --database.dbPath ./viepropchain/ganache-data-dev --accounts 10 --deterministic --host 0.0.0.0 --port 8545`;

    // Script khởi động tất cả services
    const servicesScript = this.isWindows
      ? `@echo off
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
pause`
      : `#!/bin/bash
echo "Starting all ViePropChain services..."
# Add your bash commands here for Linux/Mac`;

    // Ghi các script files
    const ganacheFile = this.isWindows
      ? "start-ganache.bat"
      : "start-ganache.sh";
    const servicesFile = this.isWindows
      ? "start-all-services.bat"
      : "start-all-services.sh";

    fs.writeFileSync(path.join(this.rootPath, ganacheFile), ganacheScript);
    fs.writeFileSync(path.join(this.rootPath, servicesFile), servicesScript);

    if (!this.isWindows) {
      // Make scripts executable on Unix-like systems
      execSync(`chmod +x ${ganacheFile}`);
      execSync(`chmod +x ${servicesFile}`);
    }

    this.log(`✅ Created ${ganacheFile}`);
    this.log(`✅ Created ${servicesFile}`);
  }

  // Main setup process
  async setup() {
    console.log("🚀 ViePropChain Quick Setup Started");
    console.log("=====================================");

    try {
      this.checkPrerequisites();
      this.installDependencies();
      this.restoreBackupData();
      this.checkMongoDB();
      this.createStartScripts();

      console.log("\n✅ Setup completed successfully!");
      console.log("\n📋 Next steps:");
      console.log("1. Make sure MongoDB is running");
      console.log(
        "2. Start Ganache: " +
          (this.isWindows ? "start-ganache.bat" : "./start-ganache.sh")
      );
      console.log(
        "3. Start all services: " +
          (this.isWindows
            ? "start-all-services.bat"
            : "./start-all-services.sh")
      );
      console.log("4. Open browser: http://localhost:3000");
      console.log("\n🎉 Enjoy your ViePropChain NFT Marketplace!");
    } catch (error) {
      this.error(`Setup failed: ${error.message}`);
      process.exit(1);
    }
  }
}

// Run setup if called directly
if (require.main === module) {
  const setup = new QuickSetup();
  setup.setup().catch(console.error);
}

module.exports = QuickSetup;
