# 🚀 ViePropChain - Hướng dẫn Share Project SIÊU ĐỂN GIẢN

## 📦 Để share cho người khác:

### Bước 1: Tạo backup (1 lần duy nhất)
```bash
node backup-important-data.js
```

### Bước 2: Copy & Share
- Copy toàn bộ folder **`RE-Chain`**
- Gửi cho bạn (zip hoặc Google Drive, GitHub...)

## 🎯 Người nhận chỉ cần:

### Phương án 1: Setup tự động (Khuyến nghị)
```bash
# Vào folder RE-Chain và chạy 1 lệnh duy nhất:
node quick-setup.js

# Script sẽ tự động:
# ✅ Cài đặt tất cả dependencies 
# ✅ Khôi phục blockchain data
# ✅ Khôi phục smart contracts
# ✅ Tạo shortcut scripts
```

### Phương án 2: Manual setup
```bash
# 1. Cài dependencies
npm install  # trong thư mục gốc
cd viepropchain && npm install
cd database_viepropchain_microservice && npm install
# ... (cài cho tất cả services)

# 2. Khôi phục data (nếu có backup-data folder)
cd backup-data
node restore-data.js
```

## ⚡ Khởi động hệ thống:

### CHỈ CẦN 1 LỆNH DUY NHẤT:
```bash
node run.js
```

**Script `run.js` sẽ tự động:**
- 🧹 Dọn dẹp các process cũ 
- 🔗 Khởi động Ganache với blockchain data có sẵn
- 🔐 Khởi động Auth Service (Port 4010)
- ☁️ Khởi động IPFS Service (Port 4002)  
- 🏠 Khởi động Admin Service (Port 4003)
- ⛓️ Khởi động Blockchain Service (Port 4004)
- 📡 Khởi động Indexer Service (Port 4005)
- 🏪 Khởi động Marketplace Service (Port 4008)
- 👤 Khởi động User Service (Port 4006)
- 🔍 Khởi động KYC Service (Port 4007)
- 🌐 Khởi động API Gateway (Port 4000)
- ⚛️ Khởi động React Frontend (Port 3000)

**Mỗi service sẽ chạy trong terminal riêng biệt!**

## 🎯 Truy cập ứng dụng:
```
Frontend:    http://localhost:3000
API Gateway: http://localhost:4000
Blockchain:  http://localhost:8545
```

## 🔍 Troubleshooting:

### Lỗi port bị chiếm:
- Script `run.js` tự động kill các process cũ
- Nếu vẫn lỗi, restart máy hoặc kill manual

### Lỗi MongoDB:
- Cài MongoDB hoặc dùng MongoDB Atlas
- Cập nhật `MONGODB_URI` trong file `.env`

### Ganache không start:
- Xóa file `LOCK` trong `viepropchain/ganache-data-dev/`
- Hoặc xóa folder `ganache-data-dev` và restore lại từ backup

## ✅ Tóm tắt:

**Để share:** Copy folder RE-Chain → Gửi cho bạn

**Người nhận:** 
1. `node quick-setup.js` (setup 1 lần)
2. `node run.js` (khởi động mỗi lần dùng)
3. Truy cập `http://localhost:3000`

**Kết quả:** Có ngay NFT Marketplace hoàn chỉnh với blockchain data có sẵn! 🎉