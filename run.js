const { exec } = require("child_process");
const path = require("path");

// Thư mục gốc của dự án
const rootDir = "C:\\Users\\Admin\\Documents\\RE-Chain"

// Định nghĩa các tiến trình cần chạy theo thứ tự ưu tiên
// Cấu trúc: { name: <Tên terminal>, command: <Lệnh cần chạy>, cwd: <Thư mục làm việc>, delay: <ms delay> }
const processes = [
  // 🔗 1. Blockchain Infrastructure (Khởi động đầu tiên)
  {
    name: "🔗 Ganache Blockchain",
    command:
      'ganache -m "arm either chef prosper fish lonely rigid antique dawn stumble wife camera" --database.dbPath "./ganache-data-dev" --chain.networkId 1337 --server.port 8545 --server.host 0.0.0.0',
    cwd: path.join(rootDir, "viepropchain"),
    delay: 0,
    port: 8545,
  },

  // 🔐 2. Core Services (Authentication & Authorization)
  {
    name: "🔐 Auth Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "auth-service"
    ),
    delay: 2000,
    port: 4010,
  },

  // 📂 3. Data & Storage Services
  {
    name: "☁️ IPFS Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "ipfs-service"
    ),
    delay: 3000,
    port: 4002,
  },
  {
    name: "🏠 Admin Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "admin-service"
    ),
    delay: 4000,
    port: 4003,
  },

  // ⛓️ 4. Blockchain Services
  {
    name: "⛓️ Blockchain Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "blockchain-service"
    ),
    delay: 5000,
    port: 4004,
  },
  {
    name: "📡 Indexer Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "indexer-service"
    ),
    delay: 6000,
    port: 4005,
  },

  // 🏪 5. Business Services
  {
    name: "🏪 Marketplace Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "marketplace-service"
    ),
    delay: 7000,
    port: 4008,
  },
  {
    name: "👤 User Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "user-service"
    ),
    delay: 8000,
    port: 4006,
  },
  {
    name: "🔍 KYC Service",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "kyc-service"
    ),
    delay: 9000,
    port: 4007,
  },

  // 🌐 6. Gateway & Frontend (Cuối cùng)
  {
    name: "🌐 API Gateway",
    command: "npm start",
    cwd: path.join(
      rootDir,
      "database_viepropchain_microservice",
      "services",
      "api-gateway"
    ),
    delay: 10000,
    port: 4000,
  },
  {
    name: "⚛️ React Frontend",
    command: "npm start",
    cwd: path.join(rootDir, "viepropchain"),
    delay: 12000,
    port: 3000,
  },
];

/**
 * Hàm chạy lệnh trong một cửa sổ terminal mới với delay (dành cho Windows)
 * @param {string} name - Tên cửa sổ terminal
 * @param {string} command - Lệnh cần chạy
 * @param {string} cwd - Thư mục làm việc hiện tại
 * @param {number} delay - Thời gian delay trước khi chạy (ms)
 * @param {number} port - Port của service (để hiển thị)
 */
function runInNewTerminal(name, command, cwd, delay = 0, port = null) {
  const portInfo = port ? ` (Port: ${port})` : "";

  setTimeout(() => {
    // Tạo lệnh với màu sắc và thông tin rõ ràng
    const terminalCommand = `start "${name}${portInfo}" /d "${cwd}" cmd /k "echo Starting ${name}${portInfo} && echo Directory: ${cwd} && echo Command: ${command} && echo. && ${command}"`;

    console.log(
      `🚀 [${new Date().toLocaleTimeString()}] Starting: ${name}${portInfo}`
    );
    console.log(`   📁 Directory: ${cwd}`);
    console.log(`   ⚡ Command: ${command}`);
    console.log(`   ⏱️  Delay: ${delay}ms`);
    console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

    exec(terminalCommand, (error) => {
      if (error) {
        console.error(`❌ Error starting ${name}: ${error.message}`);
        return;
      }
      console.log(
        `✅ [${new Date().toLocaleTimeString()}] ${name} terminal opened successfully`
      );
    });
  }, delay);
}

/**
 * Hàm kill tất cả process đang chạy trên các port
 */
function killExistingProcesses() {
  const ports = [
    3000, 4000, 4002, 4003, 4004, 4005, 4006, 4007, 4008, 4010, 8545,
  ];

  console.log("🔄 Cleaning up existing processes...");

  ports.forEach((port) => {
    exec(`netstat -ano | findstr :${port}`, (error, stdout) => {
      if (!error && stdout) {
        const lines = stdout.split("\n");
        lines.forEach((line) => {
          const match = line.match(/(\d+)$/);
          if (match) {
            const pid = match[1];
            exec(`taskkill /F /PID ${pid}`, (killError) => {
              if (!killError) {
                console.log(`🗑️  Killed process on port ${port} (PID: ${pid})`);
              }
            });
          }
        });
      }
    });
  });

  // Đợi 3 giây để kill processes xong
  setTimeout(() => {
    console.log("✅ Cleanup completed. Starting services...");
    console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
    startAllServices();
  }, 3000);
}

/**
 * Hàm bắt đầu tất cả services
 */
function startAllServices() {
  processes.forEach((p) => {
    runInNewTerminal(p.name, p.command, p.cwd, p.delay || 0, p.port);
  });

  console.log("🎉 All services are being started in new terminals!");
  console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
  console.log("📊 Service Summary:");
  console.log("   🔗 Ganache Blockchain: http://localhost:8545");
  console.log("   🔐 Auth Service: http://localhost:4010");
  console.log("   ☁️  IPFS Service: http://localhost:4002");
  console.log("   🏠 Admin Service: http://localhost:4003");
  console.log("   ⛓️  Blockchain Service: http://localhost:4004");
  console.log("   📡 Indexer Service: http://localhost:4005");
  console.log("   🏪 Marketplace Service: http://localhost:4008");
  console.log("   👤 User Service: http://localhost:4006");
  console.log("   🔍 KYC Service: http://localhost:4007");
  console.log("   🌐 API Gateway: http://localhost:4000");
  console.log("   ⚛️  React Frontend: http://localhost:3000");
  console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
  console.log("⏱️  Expected startup time: ~15 seconds");
  console.log("🎯 Main URL: http://localhost:3000");
}

// Banner và khởi tạo
console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
console.log("🚀 ViePropChain Development Environment Starter");
console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
console.log("📦 Starting microservices architecture...");
console.log("🔧 Developed by: datjpro");
console.log("📅 Date: " + new Date().toLocaleString("vi-VN"));
console.log("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

// Bắt đầu với cleanup processes cũ
killExistingProcesses();
