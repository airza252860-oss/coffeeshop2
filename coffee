<!DOCTYPE html>
<html lang="th" class="light">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ระบบสั่งกาแฟออนไลน์ 2026 | Specialty Coffee</title>

  <!-- Google Fonts: Kanit -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Kanit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

  <!-- FontAwesome 6 -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- SweetAlert2 -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <!-- Chart.js -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>

  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          fontFamily: {
            sans: ['Kanit', 'sans-serif'],
          }
        }
      }
    }
  </script>

  <style>
    * {
      font-family: 'Kanit', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      background-color: #FDF8F3;
      background-image:
        radial-gradient(at 10% 10%, rgba(217, 119, 6, 0.12) 0px, transparent 50%),
        radial-gradient(at 90% 20%, rgba(166, 123, 91, 0.16) 0px, transparent 50%),
        radial-gradient(at 50% 90%, rgba(111, 78, 55, 0.10) 0px, transparent 50%);
      background-attachment: fixed;
      color: #2C1A12;
      transition: background-color 0.35s ease, color 0.35s ease;
    }

    html.dark body {
      background-color: #140E0B;
      background-image:
        radial-gradient(at 15% 15%, rgba(212, 163, 115, 0.14) 0px, transparent 50%),
        radial-gradient(at 85% 25%, rgba(120, 53, 15, 0.22) 0px, transparent 50%),
        radial-gradient(at 50% 90%, rgba(245, 158, 11, 0.08) 0px, transparent 50%);
      color: #F5EBE0;
    }

    .glass-card {
      background: rgba(255, 255, 255, 0.78);
      backdrop-filter: blur(16px);
      -webkit-backdrop-filter: blur(16px);
      border: 1px solid rgba(214, 185, 155, 0.45);
      box-shadow: 0 12px 32px -8px rgba(74, 44, 42, 0.10);
      transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
    }

    html.dark .glass-card {
      background: rgba(34, 24, 19, 0.80);
      border: 1px solid rgba(212, 163, 115, 0.22);
      box-shadow: 0 14px 36px -8px rgba(0, 0, 0, 0.55);
    }

    .menu-card:hover {
      transform: translateY(-6px) scale(1.01);
      box-shadow: 0 20px 40px -10px rgba(111, 78, 55, 0.22);
      border-color: rgba(217, 119, 6, 0.65);
    }

    html.dark .menu-card:hover {
      box-shadow: 0 20px 40px -10px rgba(212, 163, 115, 0.25);
      border-color: rgba(212, 163, 115, 0.6);
    }

    @keyframes pulse-ring {
      0% { transform: scale(0.8); opacity: 0.8; }
      70% { transform: scale(2); opacity: 0; }
      100% { transform: scale(2); opacity: 0; }
    }
    .pulse-dot::before {
      content: '';
      position: absolute;
      inset: 0;
      border-radius: 9999px;
      background-color: inherit;
      animation: pulse-ring 1.8s infinite;
    }

    .modal-backdrop {
      background: rgba(20, 14, 11, 0.65);
      backdrop-filter: blur(8px);
      -webkit-backdrop-filter: blur(8px);
    }
  </style>
</head>
<body class="min-h-screen flex flex-col justify-between antialiased selection:bg-amber-600 selection:text-white">

  <script>
    const WEB_APP_URL = "<?= typeof webAppUrl !== 'undefined' ? webAppUrl : '' ?>";
  </script>

  <!-- ==================== 1. HEADER / TOP BAR ==================== -->
  <header class="sticky top-0 z-40 glass-card rounded-b-3xl mx-2 sm:mx-4 lg:mx-8 mt-2 px-4 sm:px-6 py-3.5">
    <div class="max-w-7xl mx-auto flex flex-wrap items-center justify-between gap-4">

      <div class="flex items-center gap-3.5 cursor-pointer" onclick="switchView('customer')">
        <div class="relative w-12 h-12 sm:w-14 sm:h-14 rounded-2xl overflow-hidden shadow-md border-2 border-amber-500/40 bg-amber-100 dark:bg-stone-800 flex-shrink-0 flex items-center justify-center">
          <img src="https://kommodo.ai/i/upslvJXMH8eIMRtZ0XCy"
               alt="Coffee Ordering System 2026 Logo"
               class="w-full h-full object-cover"
               onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
          <div class="hidden w-full h-full items-center justify-center text-amber-800 dark:text-amber-400 text-2xl">
            <i class="fa-solid fa-mug-hot"></i>
          </div>
        </div>
        <div>
          <div class="flex items-center gap-2">
            <h1 class="text-lg sm:text-xl lg:text-2xl font-extrabold tracking-tight text-stone-800 dark:text-amber-100 leading-tight">
              ระบบสั่งกาแฟออนไลน์ <span class="text-amber-600 dark:text-amber-400">2026</span>
            </h1>
            <span class="hidden md:inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-amber-600/15 text-amber-800 dark:bg-amber-400/15 dark:text-amber-300 border border-amber-500/30">
              Specialty Cafe
            </span>
          </div>
          <p class="text-xs sm:text-sm text-stone-600 dark:text-stone-400">
            คัดสรรเมล็ดกาแฟคั่วสด ชงแก้วต่อแก้ว พร้อมเสิร์ฟความหอมกรุ่น
          </p>
        </div>
      </div>

      <div class="order-3 lg:order-2 w-full lg:w-auto flex items-center justify-between lg:justify-center gap-4 px-4 py-2 rounded-2xl bg-amber-900/5 dark:bg-amber-200/5 border border-amber-800/10 dark:border-amber-200/10">
        <div class="flex items-center gap-2.5">
          <i class="fa-regular fa-clock text-amber-600 dark:text-amber-400 text-lg"></i>
          <span id="live-clock" class="text-xl sm:text-2xl font-bold tracking-wider tabular-nums text-stone-800 dark:text-amber-200">
            00:00:00
          </span>
        </div>
        <div class="h-5 w-[1px] bg-stone-300 dark:bg-stone-700"></div>
        <div id="live-date" class="text-xs sm:text-sm font-medium text-stone-700 dark:text-stone-300">
          กำลังโหลดวันที่...
        </div>
      </div>

      <div class="order-2 lg:order-3 flex items-center gap-2 sm:gap-2.5">
        <div id="db-status-badge" title="สถานะการเชื่อมต่อฐานข้อมูล Google Sheets"
             class="flex items-center gap-2 px-3 py-1.5 rounded-full text-xs font-semibold bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/30">
          <span class="relative flex h-2.5 w-2.5">
            <span id="db-status-dot" class="pulse-dot relative inline-flex rounded-full h-2.5 w-2.5 bg-amber-500"></span>
          </span>
          <span id="db-status-text" class="hidden sm:inline">กำลังเชื่อมต่อ...</span>
        </div>

        <button onclick="openQueueModal()"
                class="flex items-center gap-1.5 px-3 py-2 rounded-2xl text-xs sm:text-sm font-semibold bg-amber-600/15 hover:bg-amber-600/25 text-amber-900 dark:bg-amber-400/15 dark:hover:bg-amber-400/25 dark:text-amber-200 border border-amber-500/30 transition">
          <i class="fa-solid fa-receipt"></i>
          <span class="hidden md:inline">เช็คคิวออเดอร์</span>
        </button>

        <button onclick="toggleTheme()" id="theme-toggle-btn" title="สลับโหมดสว่าง / โหมดมืด"
                class="w-10 h-10 rounded-2xl flex items-center justify-center glass-card hover:scale-105 active:scale-95 text-amber-700 dark:text-amber-300 transition">
          <i id="theme-icon" class="fa-solid fa-moon text-base"></i>
        </button>

        <button id="admin-nav-btn" onclick="handleAdminButton()"
                class="flex items-center gap-2 px-3.5 py-2 rounded-2xl text-xs sm:text-sm font-semibold bg-stone-800 hover:bg-stone-900 text-amber-100 dark:bg-amber-500 dark:hover:bg-amber-400 dark:text-stone-950 shadow-md transition active:scale-95">
          <i class="fa-solid fa-user-shield"></i>
          <span id="admin-btn-label">Admin</span>
        </button>
      </div>

    </div>
  </header>

  <!-- ==================== MAIN CONTENT ==================== -->
  <main class="flex-grow max-w-7xl w-full mx-auto px-3 sm:px-6 lg:px-8 py-6">

    <!-- ==================== VIEW 1: CUSTOMER MENU ==================== -->
    <section id="customer-view" class="space-y-6">
      <div class="glass-card rounded-3xl p-5 sm:p-7 flex flex-col lg:flex-row items-start lg:items-center justify-between gap-5">
        <div class="space-y-1.5">
          <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full text-xs font-semibold bg-amber-600 text-white shadow-sm">
            <i class="fa-solid fa-fire-flame-curved"></i>
            <span>เมนูกาแฟ Specialty ประจำปี 2026</span>
          </div>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-stone-800 dark:text-amber-100">
            เลือกแก้วโปรดของคุณได้เลย
          </h2>
          <p class="text-sm text-stone-600 dark:text-stone-300">
            คลิกที่การ์ดเมนูเพื่อเลือกระดับความหวาน ประเภทเครื่องดื่ม (ร้อน/เย็น/ปั่น) และท็อปปิ้งได้ตามใจชอบ
          </p>
        </div>

        <div class="w-full lg:w-auto flex flex-col sm:flex-row items-stretch sm:items-center gap-3">
          <div class="relative flex-grow sm:w-64">
            <i class="fa-solid fa-magnifying-glass absolute left-3.5 top-1/2 -translate-y-1/2 text-stone-400"></i>
            <input type="text" id="menu-search" oninput="renderMenuGrid()" placeholder="ค้นหาชื่อเมนูกาแฟ..."
                   class="w-full pl-10 pr-4 py-2.5 rounded-2xl text-sm bg-white/80 dark:bg-stone-900/80 border border-stone-300/70 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">
          </div>
          <button onclick="openQueueModal()" class="sm:hidden flex items-center justify-center gap-2 py-2.5 px-4 rounded-2xl text-sm font-semibold bg-amber-600 text-white shadow">
            <i class="fa-solid fa-magnifying-glass-location"></i> เช็คสถานะคิวออเดอร์ของคุณ
          </button>
        </div>
      </div>

      <!-- Category Tabs -->
      <div class="flex flex-wrap items-center justify-between gap-3">
        <div class="flex flex-wrap items-center gap-2" id="category-tabs"></div>

        <div class="text-xs sm:text-sm text-stone-600 dark:text-stone-400 flex items-center gap-2">
          <i class="fa-solid fa-chart-line text-amber-600"></i>
          <span>ยอดสั่งวันนี้รวม: <strong id="today-total-cups" class="text-amber-700 dark:text-amber-400 text-base">0</strong> แก้ว</span>
        </div>
      </div>

      <!-- Menu Cards Grid -->
      <div id="menu-grid" class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-5"></div>
    </section>

    <!-- ==================== VIEW 2: ADMIN DASHBOARD ==================== -->
    <section id="admin-view" class="hidden space-y-6">

      <!-- Admin Top Bar -->
      <div class="glass-card rounded-3xl p-5 sm:p-6 flex flex-col md:flex-row items-start md:items-center justify-between gap-4">
        <div class="flex items-center gap-4">
          <div class="relative group">
            <img id="admin-avatar-img"
                 src="https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=200&q=80"
                 alt="Admin Profile"
                 class="w-16 h-16 rounded-2xl object-cover border-2 border-amber-500 shadow-md">
            <label for="admin-avatar-upload" title="เปลี่ยนรูปโปรไฟล์แอดมิน"
                   class="absolute -bottom-1.5 -right-1.5 w-7 h-7 rounded-full bg-amber-600 hover:bg-amber-500 text-white flex items-center justify-center cursor-pointer shadow transition">
              <i class="fa-solid fa-camera text-xs"></i>
            </label>
            <input type="file" id="admin-avatar-upload" accept="image/*" class="hidden" onchange="handleAdminAvatarChange(event)">
          </div>

          <div>
            <div class="flex items-center gap-2">
              <h2 class="text-xl sm:text-2xl font-extrabold text-stone-800 dark:text-amber-100">
                แดชบอร์ดบาริสต้า & ผู้ดูแลระบบ
              </h2>
              <span class="px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-500/20 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30">
                Admin Online
              </span>
            </div>
            <p class="text-xs sm:text-sm text-stone-600 dark:text-stone-400">
              จัดการออเดอร์ เพิ่ม/ลบเมนู เปลี่ยนรูปภาพกาแฟ และดูกราฟยอดขายแบบ Real-time
            </p>
          </div>
        </div>

        <div class="flex flex-wrap items-center gap-2.5">
          <button onclick="openMenuEditorModal(null)"
                  class="px-4 py-2 rounded-2xl text-sm font-bold bg-amber-600 hover:bg-amber-500 text-white shadow transition">
            <i class="fa-solid fa-plus mr-1.5"></i>เพิ่มเมนูใหม่
          </button>
          <button onclick="switchView('customer')"
                  class="px-4 py-2 rounded-2xl text-sm font-semibold glass-card hover:bg-amber-600/10 text-stone-700 dark:text-stone-200 transition">
            <i class="fa-solid fa-store mr-1.5"></i>กลับหน้าร้าน
          </button>
          <button onclick="fetchOrdersData(true)"
                  class="px-4 py-2 rounded-2xl text-sm font-semibold bg-stone-700 hover:bg-stone-600 text-white shadow transition">
            <i class="fa-solid fa-rotate mr-1.5"></i>รีเฟรช
          </button>
          <button onclick="exportOrdersToCSV()"
                  class="px-4 py-2 rounded-2xl text-sm font-semibold bg-emerald-600 hover:bg-emerald-500 text-white shadow transition">
            <i class="fa-solid fa-file-csv mr-1.5"></i>ส่งออก CSV
          </button>
          <button onclick="logoutAdmin()"
                  class="px-4 py-2 rounded-2xl text-sm font-semibold bg-rose-600 hover:bg-rose-500 text-white shadow transition">
            <i class="fa-solid fa-right-from-bracket mr-1.5"></i>ออกจากระบบ
          </button>
        </div>
      </div>

      <!-- KPI Summary Cards -->
      <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4">
        <div class="glass-card rounded-3xl p-4">
          <div class="flex items-center justify-between text-stone-500 dark:text-stone-400 text-xs font-semibold mb-1">
            <span>ออเดอร์ทั้งหมด</span>
            <i class="fa-solid fa-clipboard-list text-amber-600 text-base"></i>
          </div>
          <div id="kpi-total-orders" class="text-2xl sm:text-3xl font-extrabold text-stone-800 dark:text-white">0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">รายการสั่งซื้อ</div>
        </div>

        <div class="glass-card rounded-3xl p-4 border-l-4 border-l-amber-500">
          <div class="flex items-center justify-between text-amber-700 dark:text-amber-400 text-xs font-semibold mb-1">
            <span>รอดำเนินการ</span>
            <i class="fa-solid fa-hourglass-half text-amber-500 text-base"></i>
          </div>
          <div id="kpi-pending" class="text-2xl sm:text-3xl font-extrabold text-amber-600 dark:text-amber-400">0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">รอรับคิวชง</div>
        </div>

        <div class="glass-card rounded-3xl p-4 border-l-4 border-l-sky-500">
          <div class="flex items-center justify-between text-sky-700 dark:text-sky-400 text-xs font-semibold mb-1">
            <span>กำลังชง</span>
            <i class="fa-solid fa-mug-hot text-sky-500 text-base"></i>
          </div>
          <div id="kpi-brewing" class="text-2xl sm:text-3xl font-extrabold text-sky-600 dark:text-sky-400">0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">บาริสต้ากำลังเตรียม</div>
        </div>

        <div class="glass-card rounded-3xl p-4 border-l-4 border-l-emerald-500">
          <div class="flex items-center justify-between text-emerald-700 dark:text-emerald-400 text-xs font-semibold mb-1">
            <span>เสร็จสิ้นแล้ว</span>
            <i class="fa-solid fa-circle-check text-emerald-500 text-base"></i>
          </div>
          <div id="kpi-completed" class="text-2xl sm:text-3xl font-extrabold text-emerald-600 dark:text-emerald-400">0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">ส่งมอบเรียบร้อย</div>
        </div>

        <div class="glass-card rounded-3xl p-4">
          <div class="flex items-center justify-between text-stone-500 dark:text-stone-400 text-xs font-semibold mb-1">
            <span>จำนวนแก้วรวม</span>
            <i class="fa-solid fa-wine-glass text-amber-700 dark:text-amber-300 text-base"></i>
          </div>
          <div id="kpi-total-cups" class="text-2xl sm:text-3xl font-extrabold text-stone-800 dark:text-white">0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">แก้ว (ไม่รวมยกเลิก)</div>
        </div>

        <div class="glass-card rounded-3xl p-4 bg-gradient-to-br from-amber-600/15 to-amber-900/10">
          <div class="flex items-center justify-between text-amber-800 dark:text-amber-300 text-xs font-semibold mb-1">
            <span>ยอดขายรวม</span>
            <i class="fa-solid fa-baht-sign text-amber-600 text-base"></i>
          </div>
          <div id="kpi-total-revenue" class="text-2xl sm:text-3xl font-extrabold text-amber-700 dark:text-amber-300">฿0</div>
          <div class="text-[11px] text-stone-500 mt-0.5">รายได้สุทธิ (บาท)</div>
        </div>
      </div>

      <!-- ==================== MENU & IMAGE MANAGEMENT SECTION ==================== -->
      <div class="glass-card rounded-3xl p-5 sm:p-6 space-y-4">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h3 class="text-lg font-extrabold text-stone-800 dark:text-amber-100 flex items-center gap-2">
              <i class="fa-solid fa-images text-amber-600"></i>
              จัดการรายการเมนูกาแฟ & รูปภาพสินค้า
            </h3>
            <p class="text-xs text-stone-600 dark:text-stone-400">
              เพิ่มเมนูใหม่ เปลี่ยนรูปภาพกาแฟ (อัปโหลดรูปหรือใส่ URL) หรือลบเมนูที่ไม่ใช้งาน
            </p>
          </div>
          <button onclick="openMenuEditorModal(null)"
                  class="px-4 py-2 rounded-2xl text-xs sm:text-sm font-bold bg-amber-600 hover:bg-amber-500 text-white shadow transition self-start sm:self-auto">
            <i class="fa-solid fa-circle-plus mr-1.5"></i>เพิ่มเมนูใหม่
          </button>
        </div>

        <div id="admin-menu-list" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4"></div>
      </div>

      <!-- 3 Interactive Charts -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-5">
        <div class="glass-card rounded-3xl p-5 flex flex-col">
          <h3 class="text-base font-bold text-stone-800 dark:text-amber-100 mb-3 flex items-center gap-2">
            <i class="fa-solid fa-chart-column text-amber-600"></i>
            ยอดสั่งซื้อแยกตามเมนู (แก้ว)
          </h3>
          <div class="relative h-64 w-full flex-grow">
            <canvas id="menuBarChart"></canvas>
          </div>
        </div>

        <div class="glass-card rounded-3xl p-5 flex flex-col">
          <h3 class="text-base font-bold text-stone-800 dark:text-amber-100 mb-3 flex items-center gap-2">
            <i class="fa-solid fa-chart-pie text-sky-500"></i>
            สัดส่วนสถานะออเดอร์
          </h3>
          <div class="relative h-64 w-full flex-grow">
            <canvas id="statusDoughnutChart"></canvas>
          </div>
        </div>

        <div class="glass-card rounded-3xl p-5 flex flex-col">
          <h3 class="text-base font-bold text-stone-800 dark:text-amber-100 mb-3 flex items-center gap-2">
            <i class="fa-solid fa-coins text-emerald-500"></i>
            ยอดขายตามประเภท (บาท)
          </h3>
          <div class="relative h-64 w-full flex-grow">
            <canvas id="typeRevenueChart"></canvas>
          </div>
        </div>
      </div>

      <!-- Order Management Table -->
      <div class="glass-card rounded-3xl p-5 sm:p-6 space-y-4">
        <div class="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
          <h3 class="text-lg font-extrabold text-stone-800 dark:text-amber-100 flex items-center gap-2">
            <i class="fa-solid fa-list-check text-amber-600"></i>
            รายการคำสั่งซื้อทั้งหมด (Real-time Google Sheets)
          </h3>

          <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-2.5">
            <input type="text" id="admin-search" oninput="renderAdminTable()" placeholder="ค้นหาคิว / ชื่อ / เบอร์โทร..."
                   class="px-3.5 py-2 rounded-xl text-xs sm:text-sm bg-white/80 dark:bg-stone-900/80 border border-stone-300 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">

            <select id="admin-filter-menu" onchange="renderAdminTable()"
                    class="px-3 py-2 rounded-xl text-xs sm:text-sm bg-white/80 dark:bg-stone-900/80 border border-stone-300 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">
              <option value="">ทุกเมนูกาแฟ</option>
            </select>

            <select id="admin-filter-type" onchange="renderAdminTable()"
                    class="px-3 py-2 rounded-xl text-xs sm:text-sm bg-white/80 dark:bg-stone-900/80 border border-stone-300 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">
              <option value="">ทุกประเภท (ร้อน/เย็น/ปั่น)</option>
              <option value="ร้อน">ร้อน (Hot)</option>
              <option value="เย็น">เย็น (Iced)</option>
              <option value="ปั่น">ปั่น (Frappe)</option>
            </select>

            <select id="admin-filter-status" onchange="renderAdminTable()"
                    class="px-3 py-2 rounded-xl text-xs sm:text-sm bg-white/80 dark:bg-stone-900/80 border border-stone-300 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">
              <option value="">ทุกสถานะออเดอร์</option>
              <option value="รอดำเนินการ">รอดำเนินการ</option>
              <option value="กำลังชง">กำลังชง</option>
              <option value="เสร็จสิ้น">เสร็จสิ้น</option>
              <option value="ยกเลิก">ยกเลิก</option>
            </select>
          </div>
        </div>

        <div class="overflow-x-auto rounded-2xl border border-stone-200/70 dark:border-stone-700/70">
          <table class="w-full text-left border-collapse text-xs sm:text-sm">
            <thead>
              <tr class="bg-stone-800 text-amber-100 dark:bg-stone-900/90 text-xs uppercase tracking-wider">
                <th class="py-3.5 px-3">เลขที่คิว</th>
                <th class="py-3.5 px-3">วัน-เวลาที่สั่ง</th>
                <th class="py-3.5 px-3">ผู้สั่ง / เบอร์โทร</th>
                <th class="py-3.5 px-3">เมนูกาแฟ</th>
                <th class="py-3.5 px-3">ประเภท / หวาน</th>
                <th class="py-3.5 px-3">ท็อปปิ้ง & หมายเหตุ</th>
                <th class="py-3.5 px-3">วิธีรับสินค้า</th>
                <th class="py-3.5 px-3 text-center">แก้ว</th>
                <th class="py-3.5 px-3 text-right">ราคารวม</th>
                <th class="py-3.5 px-3 text-center">สถานะ & จัดการ</th>
              </tr>
            </thead>
            <tbody id="admin-orders-tbody" class="divide-y divide-stone-200/60 dark:divide-stone-800"></tbody>
          </table>
        </div>
      </div>

    </section>

  </main>

  <!-- ==================== 3. MENU EDITOR MODAL (เพิ่ม/แก้ไขรูป/แก้ไขเมนู) ==================== -->
  <div id="menu-editor-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-3 sm:p-5 modal-backdrop overflow-y-auto">
    <div class="glass-card rounded-3xl w-full max-w-xl max-h-[92vh] overflow-y-auto p-5 sm:p-7 relative my-auto border-2 border-amber-500/40">
      <button onclick="closeMenuEditorModal()" class="absolute top-4 right-4 w-9 h-9 rounded-full bg-stone-200 dark:bg-stone-800 hover:bg-rose-500 hover:text-white flex items-center justify-center transition">
        <i class="fa-solid fa-xmark"></i>
      </button>

      <h3 id="menu-editor-title" class="text-xl font-extrabold text-stone-800 dark:text-amber-100 mb-4 flex items-center gap-2">
        <i class="fa-solid fa-pen-to-square text-amber-600"></i>
        <span>เพิ่มเมนูกาแฟใหม่</span>
      </h3>

      <form id="menu-editor-form" onsubmit="submitMenuEditor(event)" class="space-y-4">
        <input type="hidden" id="edit-menu-id">

        <!-- รูปภาพพรีวิว + อัปโหลดไฟล์รูป + ใส่ลิงก์รูป -->
        <div class="p-4 rounded-2xl bg-amber-900/5 dark:bg-stone-900/70 border border-amber-500/20 space-y-3">
          <div class="flex items-center gap-4">
            <div class="w-20 h-20 rounded-2xl overflow-hidden bg-white dark:bg-stone-800 border border-stone-300 dark:border-stone-700 flex items-center justify-center flex-shrink-0">
              <img id="edit-menu-preview-img" src="" alt="Preview" class="hidden w-full h-full object-cover">
              <i id="edit-menu-preview-icon" class="fa-solid fa-mug-hot text-3xl text-amber-700 dark:text-amber-300"></i>
            </div>
            <div class="flex-grow space-y-2">
              <label class="block text-xs font-bold text-stone-700 dark:text-amber-200">
                รูปภาพเมนูกาแฟ (อัปโหลดไฟล์รูป หรือ วางลิงก์รูปภาพ)
              </label>
              <div class="flex flex-wrap gap-2">
                <label class="cursor-pointer px-3 py-1.5 rounded-xl text-xs font-bold bg-amber-600 hover:bg-amber-500 text-white transition">
                  <i class="fa-solid fa-upload mr-1"></i>เลือกรูปจากเครื่อง
                  <input type="file" id="edit-menu-file" accept="image/*" class="hidden" onchange="handleMenuImageFile(event)">
                </label>
                <button type="button" onclick="clearMenuImage()" class="px-3 py-1.5 rounded-xl text-xs font-semibold bg-stone-200 dark:bg-stone-800 hover:bg-rose-500 hover:text-white transition">
                  ลบรูป (ใช้ไอคอน)
                </button>
              </div>
            </div>
          </div>
          <input type="text" id="edit-menu-image-url" oninput="onMenuImageUrlInput()" placeholder="หรือวางลิงก์รูปภาพ (https://...)"
                 class="w-full px-3.5 py-2 rounded-xl text-xs bg-white dark:bg-stone-950 border border-stone-300 dark:border-stone-700 focus:outline-none focus:ring-2 focus:ring-amber-500">
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div>
            <label class="block text-xs font-bold mb-1">ชื่อเมนูกาแฟ <span class="text-rose-500">*</span></label>
            <input type="text" id="edit-menu-name" required placeholder="เช่น คาราเมลลาเต้เย็น"
                   class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
          </div>

          <div>
            <label class="block text-xs font-bold mb-1">หมวดหมู่</label>
            <select id="edit-menu-category"
                    class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
              <option value="กาแฟดำ">กาแฟดำ</option>
              <option value="กาแฟนม">กาแฟนม</option>
              <option value="เมนูซิกเนเจอร์">เมนูซิกเนเจอร์</option>
            </select>
          </div>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
          <div>
            <label class="block text-xs font-bold mb-1">ราคาเริ่มต้น (บาท) <span class="text-rose-500">*</span></label>
            <input type="number" id="edit-menu-price" required min="1" value="55"
                   class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
          </div>

          <div>
            <label class="block text-xs font-bold mb-1">ป้ายแท็ก</label>
            <select id="edit-menu-tag"
                    class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
              <option value="New">New</option>
              <option value="Best Seller">Best Seller</option>
              <option value="Signature">Signature</option>
              <option value="Popular">Popular</option>
              <option value="Classic">Classic</option>
              <option value="Refreshing">Refreshing</option>
            </select>
          </div>

          <div>
            <label class="block text-xs font-bold mb-1">ประเภทเริ่มต้น</label>
            <select id="edit-menu-default-type"
                    class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
              <option value="เย็น">เย็น</option>
              <option value="ร้อน">ร้อน</option>
              <option value="ปั่น">ปั่น</option>
            </select>
          </div>
        </div>

        <div>
          <label class="block text-xs font-bold mb-1">คำอธิบายรสชาติเมนู</label>
          <textarea id="edit-menu-desc" rows="2" placeholder="อธิบายรสชาติหรือจุดเด่นของเมนู..."
                    class="w-full px-3.5 py-2 rounded-xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700"></textarea>
        </div>

        <div class="flex justify-end gap-2.5 pt-2">
          <button type="button" onclick="closeMenuEditorModal()" class="px-4 py-2.5 rounded-2xl text-sm font-semibold bg-stone-200 dark:bg-stone-800 hover:bg-stone-300 transition">
            ยกเลิก
          </button>
          <button type="submit" class="px-6 py-2.5 rounded-2xl text-sm font-bold bg-amber-600 hover:bg-amber-500 text-white shadow transition">
            <i class="fa-solid fa-floppy-disk mr-1.5"></i>บันทึกเมนู
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- ==================== 4. ORDER CUSTOMIZATION MODAL ==================== -->
  <div id="order-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-3 sm:p-5 modal-backdrop overflow-y-auto">
    <div class="glass-card rounded-3xl w-full max-w-3xl max-h-[92vh] overflow-y-auto p-5 sm:p-7 relative my-auto border-2 border-amber-500/40">
      <button onclick="closeOrderModal()" class="absolute top-4 right-4 w-10 h-10 rounded-full bg-stone-200/80 dark:bg-stone-800 hover:bg-rose-500 hover:text-white flex items-center justify-center transition">
        <i class="fa-solid fa-xmark text-lg"></i>
      </button>

      <div class="flex items-center gap-3.5 pb-4 border-b border-stone-300/60 dark:border-stone-700/60">
        <div id="modal-menu-visual" class="w-16 h-16 rounded-2xl overflow-hidden bg-amber-600 text-white flex items-center justify-center text-2xl shadow-md flex-shrink-0">
          <i class="fa-solid fa-mug-hot"></i>
        </div>
        <div class="pr-8">
          <span id="modal-menu-badge" class="inline-block px-2.5 py-0.5 rounded-full text-xs font-bold bg-amber-500/20 text-amber-800 dark:text-amber-300 mb-1">
            Best Seller
          </span>
          <h3 class="text-xl sm:text-2xl font-extrabold text-stone-800 dark:text-amber-100">
            ปรับแต่งเครื่องดื่มของคุณ
          </h3>
          <p id="modal-menu-desc" class="text-xs sm:text-sm text-stone-600 dark:text-stone-400">
            รายละเอียดรสชาติเมนู
          </p>
        </div>
      </div>

      <form id="coffee-order-form" onsubmit="submitCoffeeOrder(event)" class="mt-5 space-y-5">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">
              <i class="fa-solid fa-mug-saucer mr-1.5 text-amber-600"></i>เมนูกาแฟที่เลือก
            </label>
            <select id="order-menu-select" onchange="onMenuSelectChange()"
                    class="w-full px-4 py-2.5 rounded-2xl text-sm font-semibold bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700 focus:ring-2 focus:ring-amber-500 focus:outline-none">
            </select>
          </div>

          <div>
            <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">
              <i class="fa-solid fa-temperature-half mr-1.5 text-amber-600"></i>ประเภทเครื่องดื่ม
            </label>
            <div class="grid grid-cols-3 gap-2">
              <label class="cursor-pointer">
                <input type="radio" name="drinkType" value="ร้อน" data-price="0" onchange="calculateOrderTotal()" class="peer sr-only">
                <div class="text-center py-2 px-2 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white peer-checked:border-amber-600 font-semibold text-xs sm:text-sm transition">
                  ร้อน <span class="block text-[11px] opacity-80">+0 ฿</span>
                </div>
              </label>
              <label class="cursor-pointer">
                <input type="radio" name="drinkType" value="เย็น" data-price="5" onchange="calculateOrderTotal()" class="peer sr-only" checked>
                <div class="text-center py-2 px-2 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white peer-checked:border-amber-600 font-semibold text-xs sm:text-sm transition">
                  เย็น <span class="block text-[11px] opacity-80">+5 ฿</span>
                </div>
              </label>
              <label class="cursor-pointer">
                <input type="radio" name="drinkType" value="ปั่น" data-price="15" onchange="calculateOrderTotal()" class="peer sr-only">
                <div class="text-center py-2 px-2 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white peer-checked:border-amber-600 font-semibold text-xs sm:text-sm transition">
                  ปั่น <span class="block text-[11px] opacity-80">+15 ฿</span>
                </div>
              </label>
            </div>
          </div>
        </div>

        <div>
          <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">
            <i class="fa-solid fa-droplet mr-1.5 text-amber-600"></i>ระดับความหวาน (Sweetness Level)
          </label>
          <div class="grid grid-cols-3 sm:grid-cols-6 gap-2">
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="0% (ไม่หวาน)" class="peer sr-only">
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                0%<span class="block text-[10px] font-normal">ไม่หวาน</span>
              </div>
            </label>
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="25% (หวานน้อยมาก)" class="peer sr-only">
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                25%<span class="block text-[10px] font-normal">น้อยมาก</span>
              </div>
            </label>
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="50% (หวานน้อย)" class="peer sr-only">
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                50%<span class="block text-[10px] font-normal">หวานน้อย</span>
              </div>
            </label>
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="75% (หวานพอดี)" class="peer sr-only">
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                75%<span class="block text-[10px] font-normal">หวานพอดี</span>
              </div>
            </label>
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="100% (หวานปกติ)" class="peer sr-only" checked>
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                100%<span class="block text-[10px] font-normal">หวานปกติ</span>
              </div>
            </label>
            <label class="cursor-pointer">
              <input type="radio" name="sweetness" value="125% (หวานมาก)" class="peer sr-only">
              <div class="text-center py-2 px-1 rounded-xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-700 peer-checked:text-white font-semibold text-xs transition">
                125%<span class="block text-[10px] font-normal">หวานมาก</span>
              </div>
            </label>
          </div>
        </div>

        <div>
          <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">
            <i class="fa-solid fa-plus-circle mr-1.5 text-amber-600"></i>ท็อปปิ้งเพิ่มเติม (เลือกได้หลายรายการ)
          </label>
          <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-2">
            <label class="flex items-center gap-2.5 p-2.5 rounded-2xl border border-stone-300/80 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 cursor-pointer hover:border-amber-500 transition">
              <input type="checkbox" name="toppings" value="เพิ่มช็อตเอสเปรสโซ (+15฿)" data-price="15" onchange="calculateOrderTotal()" class="w-4 h-4 accent-amber-600 rounded">
              <span class="text-xs sm:text-sm font-medium flex-grow">เพิ่มช็อตเอสเปรสโซ</span>
              <span class="text-xs font-bold text-amber-600">+15฿</span>
            </label>
            <label class="flex items-center gap-2.5 p-2.5 rounded-2xl border border-stone-300/80 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 cursor-pointer hover:border-amber-500 transition">
              <input type="checkbox" name="toppings" value="วิปครีม (+10฿)" data-price="10" onchange="calculateOrderTotal()" class="w-4 h-4 accent-amber-600 rounded">
              <span class="text-xs sm:text-sm font-medium flex-grow">วิปครีม</span>
              <span class="text-xs font-bold text-amber-600">+10฿</span>
            </label>
            <label class="flex items-center gap-2.5 p-2.5 rounded-2xl border border-stone-300/80 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 cursor-pointer hover:border-amber-500 transition">
              <input type="checkbox" name="toppings" value="ซอสคาราเมล (+10฿)" data-price="10" onchange="calculateOrderTotal()" class="w-4 h-4 accent-amber-600 rounded">
              <span class="text-xs sm:text-sm font-medium flex-grow">ซอสคาราเมล</span>
              <span class="text-xs font-bold text-amber-600">+10฿</span>
            </label>
            <label class="flex items-center gap-2.5 p-2.5 rounded-2xl border border-stone-300/80 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 cursor-pointer hover:border-amber-500 transition">
              <input type="checkbox" name="toppings" value="ไข่มุกบราวน์ชูการ์ (+10฿)" data-price="10" onchange="calculateOrderTotal()" class="w-4 h-4 accent-amber-600 rounded">
              <span class="text-xs sm:text-sm font-medium flex-grow">ไข่มุกบราวน์ชูการ์</span>
              <span class="text-xs font-bold text-amber-600">+10฿</span>
            </label>
            <label class="flex items-center gap-2.5 p-2.5 rounded-2xl border border-stone-300/80 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 cursor-pointer hover:border-amber-500 transition sm:col-span-2 lg:col-span-2">
              <input type="checkbox" name="toppings" value="เปลี่ยนเป็นนมโอ๊ต/อัลมอนด์ (+15฿)" data-price="15" onchange="calculateOrderTotal()" class="w-4 h-4 accent-amber-600 rounded">
              <span class="text-xs sm:text-sm font-medium flex-grow">เปลี่ยนเป็นนมโอ๊ต / อัลมอนด์</span>
              <span class="text-xs font-bold text-amber-600">+15฿</span>
            </label>
          </div>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 items-end">
          <div>
            <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">จำนวนแก้ว (1-20)</label>
            <div class="flex items-center gap-2">
              <button type="button" onclick="adjustQuantity(-1)" class="w-10 h-10 rounded-xl bg-stone-200 dark:bg-stone-800 hover:bg-amber-600 hover:text-white font-bold text-lg transition">-</button>
              <input type="number" id="order-quantity" value="1" min="1" max="20" readonly
                     class="w-16 text-center py-2 rounded-xl font-extrabold text-lg bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700">
              <button type="button" onclick="adjustQuantity(1)" class="w-10 h-10 rounded-xl bg-stone-200 dark:bg-stone-800 hover:bg-amber-600 hover:text-white font-bold text-lg transition">+</button>
            </div>
          </div>

          <div class="sm:col-span-2">
            <label class="block text-sm font-bold mb-1.5 text-stone-700 dark:text-amber-200">
              <i class="fa-solid fa-comment-dots mr-1.5 text-amber-600"></i>หมายเหตุเพิ่มเติมถึงบาริสต้า
            </label>
            <input type="text" id="order-note" placeholder="เช่น แยกน้ำแข็ง, น้ำแข็งน้อย, ไม่รับหลอด..."
                   class="w-full px-4 py-2.5 rounded-2xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700 focus:ring-2 focus:ring-amber-500 focus:outline-none">
          </div>
        </div>

        <hr class="border-stone-300/60 dark:border-stone-700/60">

        <div class="space-y-4">
          <h4 class="text-base font-extrabold text-stone-800 dark:text-amber-100 flex items-center gap-2">
            <i class="fa-solid fa-user-check text-amber-600"></i>ข้อมูลผู้สั่งซื้อและการรับสินค้า
          </h4>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs sm:text-sm font-bold mb-1 text-stone-700 dark:text-stone-300">
                ชื่อผู้สั่งซื้อ (สำหรับเรียกคิว) <span class="text-rose-500">*</span>
              </label>
              <input type="text" id="customer-name" required placeholder="กรอกชื่อเล่น หรือ ชื่อ-นามสกุล"
                     class="w-full px-4 py-2.5 rounded-2xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700 focus:ring-2 focus:ring-amber-500 focus:outline-none">
            </div>

            <div>
              <label class="block text-xs sm:text-sm font-bold mb-1 text-stone-700 dark:text-stone-300">
                เบอร์โทรศัพท์ติดต่อ (ตัวเลข 10 หลัก) <span class="text-rose-500">*</span>
              </label>
              <input type="tel" id="customer-phone" required maxlength="10" oninput="this.value = this.value.replace(/[^0-9]/g, '')" placeholder="08XXXXXXXX"
                     class="w-full px-4 py-2.5 rounded-2xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700 focus:ring-2 focus:ring-amber-500 focus:outline-none">
            </div>
          </div>

          <div>
            <label class="block text-xs sm:text-sm font-bold mb-1.5 text-stone-700 dark:text-stone-300">รูปแบบการรับสินค้า</label>
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-2.5">
              <label class="cursor-pointer">
                <input type="radio" name="pickupType" value="รับเองที่เคาน์เตอร์ร้าน" onchange="togglePickupDetail()" class="peer sr-only" checked>
                <div class="p-3 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white text-xs sm:text-sm font-semibold text-center transition">
                  <i class="fa-solid fa-bag-shopping mr-1"></i>รับเองที่เคาน์เตอร์
                </div>
              </label>
              <label class="cursor-pointer">
                <input type="radio" name="pickupType" value="ทานที่ร้าน" onchange="togglePickupDetail()" class="peer sr-only">
                <div class="p-3 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white text-xs sm:text-sm font-semibold text-center transition">
                  <i class="fa-solid fa-chair mr-1"></i>ทานที่ร้าน (ระบุโต๊ะ)
                </div>
              </label>
              <label class="cursor-pointer">
                <input type="radio" name="pickupType" value="จัดส่งภายในอาคาร/ห้องเรียน" onchange="togglePickupDetail()" class="peer sr-only">
                <div class="p-3 rounded-2xl border border-stone-300 dark:border-stone-700 bg-white/70 dark:bg-stone-900/70 peer-checked:bg-amber-600 peer-checked:text-white text-xs sm:text-sm font-semibold text-center transition">
                  <i class="fa-solid fa-building mr-1"></i>จัดส่งในอาคาร/ห้อง
                </div>
              </label>
            </div>
          </div>

          <div id="pickup-detail-box" class="hidden">
            <label id="pickup-detail-label" class="block text-xs sm:text-sm font-bold mb-1 text-amber-700 dark:text-amber-300">
              ระบุหมายเลขโต๊ะ / สถานที่จัดส่ง <span class="text-rose-500">*</span>
            </label>
            <input type="text" id="pickup-detail-input" placeholder="เช่น โต๊ะ 4 หรือ อาคาร 2 ห้อง 205"
                   class="w-full px-4 py-2.5 rounded-2xl text-sm bg-white/90 dark:bg-stone-900 border border-amber-500 focus:ring-2 focus:ring-amber-500 focus:outline-none">
          </div>
        </div>

        <div class="p-4 sm:p-5 rounded-3xl bg-gradient-to-r from-amber-800 to-stone-900 text-white flex flex-col sm:flex-row items-center justify-between gap-4 shadow-lg">
          <div>
            <div class="text-xs text-amber-200/90">ราคารวมสุทธิ (Net Total)</div>
            <div class="flex items-baseline gap-2">
              <span id="order-total-price" class="text-3xl sm:text-4xl font-extrabold text-amber-400">50</span>
              <span class="text-base font-semibold">บาท</span>
            </div>
            <div id="order-price-breakdown" class="text-[11px] text-stone-300 mt-0.5"></div>
          </div>

          <button type="submit" id="submit-order-btn"
                  class="w-full sm:w-auto px-7 py-3.5 rounded-2xl bg-amber-500 hover:bg-amber-400 text-stone-950 font-extrabold text-base shadow-xl transition transform active:scale-95 flex items-center justify-center gap-2">
            <i class="fa-solid fa-check-circle"></i>
            <span>ยืนยันสั่งกาแฟทันที</span>
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- ==================== 5. QUEUE MODAL ==================== -->
  <div id="queue-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-3 sm:p-5 modal-backdrop overflow-y-auto">
    <div class="glass-card rounded-3xl w-full max-w-2xl max-h-[90vh] overflow-y-auto p-5 sm:p-7 relative my-auto border-2 border-amber-500/40">
      <button onclick="closeQueueModal()" class="absolute top-4 right-4 w-9 h-9 rounded-full bg-stone-200 dark:bg-stone-800 hover:bg-rose-500 hover:text-white flex items-center justify-center transition">
        <i class="fa-solid fa-xmark"></i>
      </button>

      <div class="flex items-center gap-3 mb-4">
        <div class="w-12 h-12 rounded-2xl bg-amber-600/20 text-amber-700 dark:text-amber-300 flex items-center justify-center text-xl">
          <i class="fa-solid fa-bell-concierge"></i>
        </div>
        <div>
          <h3 class="text-xl font-extrabold text-stone-800 dark:text-amber-100">ตรวจสอบสถานะคิวออเดอร์</h3>
          <p class="text-xs text-stone-600 dark:text-stone-400">ค้นหาด้วยเบอร์โทรศัพท์ หรือดูสถานะคิวล่าสุดแบบ Real-time</p>
        </div>
      </div>

      <div class="flex gap-2 mb-5">
        <input type="text" id="queue-search-input" oninput="renderQueueList()" placeholder="กรอกเบอร์โทรศัพท์ 10 หลัก หรือ เลขที่คิว (เช่น CF-001)..."
               class="flex-grow px-4 py-2.5 rounded-2xl text-sm bg-white/90 dark:bg-stone-900 border border-stone-300 dark:border-stone-700 focus:ring-2 focus:ring-amber-500 focus:outline-none">
        <button onclick="fetchOrdersData(true)" class="px-4 py-2.5 rounded-2xl bg-amber-600 hover:bg-amber-500 text-white text-sm font-semibold transition">
          <i class="fa-solid fa-rotate"></i>
        </button>
      </div>

      <div id="queue-list-container" class="space-y-3 max-h-[55vh] overflow-y-auto pr-1"></div>
    </div>
  </div>

  <!-- ==================== 6. FAB ==================== -->
  <div class="fixed bottom-5 right-5 z-40 flex flex-col items-end gap-2.5">
    <div id="fab-menu" class="hidden flex-col items-end gap-2 mb-1">
      <button onclick="scrollToTop()" class="flex items-center gap-2 px-3.5 py-2 rounded-full glass-card text-xs font-bold shadow-lg hover:scale-105 transition">
        <span>เลื่อนขึ้นบนสุด</span>
        <i class="fa-solid fa-arrow-up text-amber-600"></i>
      </button>
      <button onclick="fetchOrdersData(true)" class="flex items-center gap-2 px-3.5 py-2 rounded-full glass-card text-xs font-bold shadow-lg hover:scale-105 transition">
        <span>รีเฟรชข้อมูลล่าสุด</span>
        <i class="fa-solid fa-rotate text-sky-500"></i>
      </button>
      <button onclick="openQueueModal()" class="flex items-center gap-2 px-3.5 py-2 rounded-full glass-card text-xs font-bold shadow-lg hover:scale-105 transition">
        <span>เช็คสถานะคิวออเดอร์</span>
        <i class="fa-solid fa-receipt text-emerald-500"></i>
      </button>
      <button onclick="toggleTheme()" class="flex items-center gap-2 px-3.5 py-2 rounded-full glass-card text-xs font-bold shadow-lg hover:scale-105 transition">
        <span>สลับโหมดมืด / สว่าง</span>
        <i class="fa-solid fa-circle-half-stroke text-amber-500"></i>
      </button>
    </div>

    <button onclick="toggleFabMenu()" id="fab-main-btn" title="เมนูลัดอำนวยความสะดวก"
            class="w-14 h-14 rounded-full bg-gradient-to-tr from-amber-700 to-amber-500 text-white shadow-2xl flex items-center justify-center text-xl hover:scale-110 active:scale-95 transition">
      <i id="fab-icon" class="fa-solid fa-bolt"></i>
    </button>
  </div>

  <!-- ==================== 7. FOOTER ==================== -->
  <footer class="glass-card rounded-t-3xl mx-2 sm:mx-4 lg:mx-8 mt-8 py-4 px-6 text-center">
    <p class="text-xs sm:text-sm font-medium text-stone-700 dark:text-stone-300">
      © 2026 ระบบสั่งกาแฟออนไลน์ 10 เมนู | ผู้จัดทำ <span class="font-bold text-amber-700 dark:text-amber-400">นางสาว วรรณนิภา วง์วิกย์กรณ์Com&IT NEWs</span>
    </p>
  </footer>

  <!-- ==================== JAVASCRIPT ==================== -->
  <script>
    const INITIAL_MENUS = [
      { id: 1, name: 'เอสเปรสโซ (Espresso)', category: 'กาแฟดำ', desc: 'เข้มข้น หอมกรุ่นเมล็ดกาแฟคั่วสด ช็อตแท้เต็มรส', basePrice: 45, tag: 'Classic', tagColor: 'bg-stone-700 text-amber-100', icon: 'fa-mug-hot', defaultType: 'ร้อน', imageUrl: '' },
      { id: 2, name: 'อเมริกาโน (Americano)', category: 'กาแฟดำ', desc: 'กาแฟดำรสละมุน ดื่มง่าย สดชื่น คาเฟอีนเต็มแก้ว', basePrice: 50, tag: 'Best Seller', tagColor: 'bg-amber-600 text-white', icon: 'fa-glass-water', defaultType: 'เย็น', imageUrl: '' },
      { id: 3, name: 'ลาเต้ (Cafe Latte)', category: 'กาแฟนม', desc: 'ช็อตเอสเปรสโซผสานนมสดเนื้อเนียนนุ่ม กลมกล่อม', basePrice: 55, tag: 'Best Seller', tagColor: 'bg-amber-600 text-white', icon: 'fa-mug-saucer', defaultType: 'เย็น', imageUrl: '' },
      { id: 4, name: 'คาปูชิโน (Cappuccino)', category: 'กาแฟนม', desc: 'กาแฟเข้มข้นท็อปด้วยฟองนมนุ่มละมุน โรยผงซินนามอน', basePrice: 55, tag: 'Classic', tagColor: 'bg-stone-700 text-amber-100', icon: 'fa-cloud-meatball', defaultType: 'เย็น', imageUrl: '' },
      { id: 5, name: 'มอคค่า (Cafe Mocha)', category: 'กาแฟนม', desc: 'กาแฟคั่วเข้มผสานโกโก้ช็อกโกแลตแท้ หอมหวานลงตัว', basePrice: 60, tag: 'Popular', tagColor: 'bg-orange-600 text-white', icon: 'fa-cookie-bite', defaultType: 'เย็น', imageUrl: '' },
      { id: 6, name: 'คาราเมล มัคคิอาโต (Caramel Macchiato)', category: 'กาแฟนม', desc: 'นมสดหอมมันราดซอสคาราเมลและช็อตเอสเปรสโซ', basePrice: 65, tag: 'Popular', tagColor: 'bg-orange-600 text-white', icon: 'fa-ice-cream', defaultType: 'เย็น', imageUrl: '' },
      { id: 7, name: 'เอสเย็นสไตล์ไทย (Thai Iced Espresso)', category: 'เมนูซิกเนเจอร์', desc: 'เข้มข้น หวานมัน หอมกลิ่นกาแฟคั่วกลาง-เข้มสูตรไทย', basePrice: 55, tag: 'Best Seller', tagColor: 'bg-amber-600 text-white', icon: 'fa-fire-flame-curved', defaultType: 'เย็น', imageUrl: '' },
      { id: 8, name: 'อเมริกาโนน้ำผึ้งมะนาว (Honey Lemon)', category: 'เมนูซิกเนเจอร์', desc: 'กาแฟดำสดชื่นผสานน้ำผึ้งแท้และน้ำมะนาวคั้นสด', basePrice: 65, tag: 'Refreshing', tagColor: 'bg-emerald-600 text-white', icon: 'fa-lemon', defaultType: 'เย็น', imageUrl: '' },
      { id: 9, name: 'เดอร์ตี้ คอฟฟี่ (Dirty Coffee)', category: 'เมนูซิกเนเจอร์', desc: 'นมสดเย็นจัดแยกชั้นสวยงาม ราดด้วยช็อตเอสเปรสโซเข้ม', basePrice: 70, tag: 'Signature', tagColor: 'bg-purple-700 text-white', icon: 'fa-layer-group', defaultType: 'เย็น', imageUrl: '' },
      { id: 10, name: 'มัทฉะ เอสเปรสโซ ลาเต้ (Matcha Espresso)', category: 'เมนูซิกเนเจอร์', desc: 'ชาเขียวมัทฉะพรีเมียมแท้ผสานความเข้มของช็อตกาแฟ', basePrice: 75, tag: 'Signature', tagColor: 'bg-purple-700 text-white', icon: 'fa-leaf', defaultType: 'เย็น', imageUrl: '' }
    ];

    let coffeeMenus = [...INITIAL_MENUS];
    let allOrders = [];
    let todayDateBE = '';
    let selectedCategory = 'ทั้งหมด';
    let isAdminLoggedIn = false;
    let chartInstances = { menu: null, status: null, type: null };

    document.addEventListener('DOMContentLoaded', () => {
      initTheme();
      startLiveClock();
      renderCategoryTabs();
      populateMenuDropdowns();
      renderMenuGrid();
      loadSavedAdminAvatar();
      fetchOrdersData(false);
      setInterval(() => fetchOrdersData(false), 30000);
    });

    function initTheme() {
      const savedTheme = localStorage.getItem('coffee_theme_2026') || 'light';
      const htmlEl = document.documentElement;
      const iconEl = document.getElementById('theme-icon');
      if (savedTheme === 'dark') {
        htmlEl.classList.add('dark');
        iconEl.className = 'fa-solid fa-sun text-base';
      } else {
        htmlEl.classList.remove('dark');
        iconEl.className = 'fa-solid fa-moon text-base';
      }
    }

    function toggleTheme() {
      const isDark = document.documentElement.classList.toggle('dark');
      localStorage.setItem('coffee_theme_2026', isDark ? 'dark' : 'light');
      document.getElementById('theme-icon').className = isDark ? 'fa-solid fa-sun text-base' : 'fa-solid fa-moon text-base';
      if (isAdminLoggedIn) updateAdminCharts();
    }

    function startLiveClock() {
      const thaiDays = ['อาทิตย์', 'จันทร์', 'อังคาร', 'พุธ', 'พฤหัสบดี', 'ศุกร์', 'เสาร์'];
      const thaiMonths = ['มกราคม', 'กุมภาพันธ์', 'มีนาคม', 'เมษายน', 'พฤษภาคม', 'มิถุนายน', 'กรกฎาคม', 'สิงหาคม', 'กันยายน', 'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม'];
      function updateClock() {
        const now = new Date();
        document.getElementById('live-clock').textContent =
          `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}:${String(now.getSeconds()).padStart(2, '0')}`;
        document.getElementById('live-date').textContent =
          `วัน${thaiDays[now.getDay()]}ที่ ${now.getDate()} ${thaiMonths[now.getMonth()]} ${now.getFullYear() + 543}`;
      }
      updateClock();
      setInterval(updateClock, 1000);
    }

    function setConnectionStatus(status) {
      const badge = document.getElementById('db-status-badge');
      const dot = document.getElementById('db-status-dot');
      const text = document.getElementById('db-status-text');
      if (status === 'online') {
        badge.className = 'flex items-center gap-2 px-3 py-1.5 rounded-full text-xs font-semibold bg-emerald-500/15 text-emerald-800 dark:text-emerald-300 border border-emerald-500/30';
        dot.className = 'pulse-dot relative inline-flex rounded-full h-2.5 w-2.5 bg-emerald-500';
        text.textContent = 'ออนไลน์';
      } else if (status === 'loading') {
        badge.className = 'flex items-center gap-2 px-3 py-1.5 rounded-full text-xs font-semibold bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/30';
        dot.className = 'pulse-dot relative inline-flex rounded-full h-2.5 w-2.5 bg-amber-500';
        text.textContent = 'กำลังโหลด...';
      } else {
        badge.className = 'flex items-center gap-2 px-3 py-1.5 rounded-full text-xs font-semibold bg-rose-500/15 text-rose-800 dark:text-rose-300 border border-rose-500/30';
        dot.className = 'pulse-dot relative inline-flex rounded-full h-2.5 w-2.5 bg-rose-500';
        text.textContent = 'ออฟไลน์';
      }
    }

    function fetchOrdersData(showToast = false) {
      setConnectionStatus('loading');
      if (typeof google !== 'undefined' && google.script && google.script.run) {
        google.script.run
          .withSuccessHandler((res) => {
            if (res && res.success) {
              setConnectionStatus('online');
              allOrders = res.orders || [];
              if (res.menus && res.menus.length > 0) {
                coffeeMenus = res.menus;
              }
              todayDateBE = res.todayDateBE || getLocalTodayBE();
              renderCategoryTabs();
              populateMenuDropdowns();
              renderMenuGrid();
              renderQueueList();
              if (isAdminLoggedIn) updateAdminDashboard();
              if (showToast) {
                Swal.fire({ toast: true, position: 'top-end', icon: 'success', title: 'อัปเดตข้อมูลล่าสุดเรียบร้อย', showConfirmButton: false, timer: 1800 });
              }
            } else {
              setConnectionStatus('offline');
            }
          })
          .withFailureHandler(() => setConnectionStatus('offline'))
          .checkConnectionAndGetData();
      } else {
        setTimeout(() => {
          setConnectionStatus('offline');
          todayDateBE = getLocalTodayBE();
          renderMenuGrid();
        }, 500);
      }
    }

    function getLocalTodayBE() {
      const now = new Date();
      return `${String(now.getDate()).padStart(2, '0')}/${String(now.getMonth() + 1).padStart(2, '0')}/${now.getFullYear() + 543}`;
    }

    function renderCategoryTabs() {
      const cats = ['ทั้งหมด', 'กาแฟดำ', 'กาแฟนม', 'เมนูซิกเนเจอร์'];
      const container = document.getElementById('category-tabs');
      container.innerHTML = cats.map(cat => {
        const count = cat === 'ทั้งหมด' ? coffeeMenus.length : coffeeMenus.filter(m => m.category === cat).length;
        const active = selectedCategory === cat;
        return `
          <button onclick="setCategory('${cat}')" data-cat="${cat}"
                  class="cat-btn px-4 py-2 rounded-2xl text-sm font-semibold transition ${active ? 'bg-amber-700 text-white shadow-md' : 'glass-card hover:bg-amber-600/10 text-stone-700 dark:text-stone-200'}">
            ${cat} (${count})
          </button>
        `;
      }).join('');
    }

    function setCategory(cat) {
      selectedCategory = cat;
      renderCategoryTabs();
      renderMenuGrid();
    }

    function populateMenuDropdowns() {
      const orderSelect = document.getElementById('order-menu-select');
      const currentVal = orderSelect.value;
      orderSelect.innerHTML = coffeeMenus.map(m =>
        `<option value="${m.id}">${m.id}. ${m.name} (เริ่มต้น ${m.basePrice} บาท)</option>`
      ).join('');
      if (currentVal) orderSelect.value = currentVal;

      const adminFilterMenu = document.getElementById('admin-filter-menu');
      const currentFilter = adminFilterMenu.value;
      adminFilterMenu.innerHTML = `<option value="">ทุกเมนูกาแฟ</option>` + coffeeMenus.map(m =>
        `<option value="${m.name}">${m.name}</option>`
      ).join('');
      if (currentFilter) adminFilterMenu.value = currentFilter;
    }

    function getTodayMenuCupsMap() {
      const map = {};
      let totalTodayCups = 0;
      const targetDate = todayDateBE || getLocalTodayBE();
      allOrders.forEach(order => {
        if (order.status !== 'ยกเลิก' && String(order.timestamp).startsWith(targetDate)) {
          const qty = Number(order.quantity) || 1;
          map[order.menuName] = (map[order.menuName] || 0) + qty;
          totalTodayCups += qty;
        }
      });
      document.getElementById('today-total-cups').textContent = totalTodayCups;
      return map;
    }

    function renderMenuVisualHtml(menu, sizeClass = 'w-full h-36 rounded-2xl') {
      if (menu.imageUrl && menu.imageUrl.trim() !== '') {
        return `<img src="${menu.imageUrl}" alt="${menu.name}" class="${sizeClass} object-cover shadow-sm border border-amber-500/20" onerror="this.outerHTML='<div class=\\'${sizeClass} bg-gradient-to-br from-amber-600/20 to-amber-900/20 flex items-center justify-center text-3xl text-amber-800 dark:text-amber-300\\'><i class=\\'fa-solid ${menu.icon || 'fa-mug-hot'}\\'></i></div>';">`;
      }
      return `<div class="${sizeClass} bg-gradient-to-br from-amber-600/20 to-amber-900/20 dark:from-amber-400/20 dark:to-amber-700/20 flex items-center justify-center text-3xl text-amber-800 dark:text-amber-300 shadow-inner"><i class="fa-solid ${menu.icon || 'fa-mug-hot'}"></i></div>`;
    }

    function renderMenuGrid() {
      const grid = document.getElementById('menu-grid');
      const keyword = (document.getElementById('menu-search').value || '').toLowerCase().trim();
      const todayCupsMap = getTodayMenuCupsMap();

      const filtered = coffeeMenus.filter(menu => {
        const matchCat = selectedCategory === 'ทั้งหมด' || menu.category === selectedCategory;
        const matchSearch = menu.name.toLowerCase().includes(keyword) || menu.desc.toLowerCase().includes(keyword);
        return matchCat && matchSearch;
      });

      if (filtered.length === 0) {
        grid.innerHTML = `
          <div class="col-span-full glass-card rounded-3xl p-10 text-center">
            <i class="fa-solid fa-mug-saucer text-4xl text-stone-400 mb-3"></i>
            <p class="text-base font-bold text-stone-600 dark:text-stone-300">ไม่พบเมนูกาแฟที่ค้นหา</p>
          </div>
        `;
        return;
      }

      grid.innerHTML = filtered.map(menu => {
        const soldToday = todayCupsMap[menu.name] || 0;
        return `
          <div onclick="openOrderModal(${menu.id})"
               class="menu-card glass-card rounded-3xl p-4 flex flex-col justify-between cursor-pointer relative overflow-hidden group">
            <div>
              <div class="flex items-center justify-between gap-2 mb-2.5">
                <span class="w-7 h-7 rounded-xl bg-amber-800/10 dark:bg-amber-300/15 text-amber-900 dark:text-amber-300 font-extrabold text-xs flex items-center justify-center">
                  #${menu.id}
                </span>
                <span class="px-2.5 py-0.5 rounded-full text-[11px] font-bold tracking-wide shadow-sm ${menu.tagColor || 'bg-amber-600 text-white'}">
                  ${menu.tag}
                </span>
              </div>

              <div class="mb-3 overflow-hidden rounded-2xl group-hover:scale-[1.02] transition-transform duration-300">
                ${renderMenuVisualHtml(menu, 'w-full h-36 rounded-2xl')}
              </div>

              <div class="text-[11px] font-semibold text-amber-700 dark:text-amber-400 mb-0.5">${menu.category}</div>
              <h3 class="text-base font-extrabold text-stone-800 dark:text-amber-100 leading-snug mb-1 group-hover:text-amber-700 dark:group-hover:text-amber-300 transition">
                ${menu.name}
              </h3>
              <p class="text-xs text-stone-600 dark:text-stone-400 line-clamp-2 leading-relaxed">
                ${menu.desc}
              </p>
            </div>

            <div class="mt-4 pt-3 border-t border-stone-200/70 dark:border-stone-700/60 space-y-2.5">
              <div class="flex items-center justify-between">
                <div>
                  <span class="text-[11px] text-stone-500 dark:text-stone-400 block">ราคาเริ่มต้น</span>
                  <span class="text-xl font-extrabold text-amber-700 dark:text-amber-400">${menu.basePrice} ฿</span>
                </div>
                <span class="inline-flex items-center gap-1 px-2.5 py-1 rounded-xl text-[11px] font-semibold bg-stone-200/70 dark:bg-stone-800 text-stone-700 dark:text-stone-300">
                  <i class="fa-solid fa-fire text-amber-600"></i>
                  วันนี้ ${soldToday} แก้ว
                </span>
              </div>

              <button type="button"
                      class="w-full py-2 px-4 rounded-2xl bg-amber-700 group-hover:bg-amber-600 dark:bg-amber-500 dark:group-hover:bg-amber-400 text-white dark:text-stone-950 font-bold text-xs sm:text-sm shadow transition flex items-center justify-center gap-2">
                <i class="fa-solid fa-cart-plus"></i>
                <span>คลิกสั่งเมนูนี้</span>
              </button>
            </div>
          </div>
        `;
      }).join('');
    }

    // ==================== ADMIN MENU CRUD & IMAGE ====================
    function renderAdminMenuList() {
      const container = document.getElementById('admin-menu-list');
      container.innerHTML = coffeeMenus.map(m => `
        <div class="p-3.5 rounded-2xl bg-white/80 dark:bg-stone-900/80 border border-stone-200 dark:border-stone-700 flex flex-col justify-between gap-3">
          <div class="flex items-center gap-3">
            <div class="w-16 h-16 rounded-xl overflow-hidden flex-shrink-0 bg-amber-100 dark:bg-stone-800 flex items-center justify-center">
              ${m.imageUrl
                ? `<img src="${m.imageUrl}" alt="${m.name}" class="w-full h-full object-cover" onerror="this.style.display='none';">`
                : `<i class="fa-solid ${m.icon || 'fa-mug-hot'} text-2xl text-amber-700 dark:text-amber-300"></i>`
              }
            </div>
            <div class="min-w-0 flex-grow">
              <div class="text-[11px] font-bold text-amber-700 dark:text-amber-400">#${m.id} • ${m.category}</div>
              <div class="font-bold text-sm text-stone-800 dark:text-amber-100 truncate">${m.name}</div>
              <div class="text-xs font-extrabold text-emerald-700 dark:text-emerald-400">${m.basePrice} บาท</div>
            </div>
          </div>

          <div class="flex items-center justify-end gap-2 pt-2 border-t border-stone-200/60 dark:border-stone-800">
            <button onclick="openMenuEditorModal(${m.id})"
                    class="px-3 py-1.5 rounded-xl text-xs font-bold bg-amber-600/15 hover:bg-amber-600 hover:text-white text-amber-800 dark:text-amber-300 transition">
              <i class="fa-solid fa-image mr-1"></i>แก้ไข / เปลี่ยนรูป
            </button>
            <button onclick="confirmDeleteMenu(${m.id}, '${String(m.name).replace(/'/g, "\\'")}')"
                    class="px-3 py-1.5 rounded-xl text-xs font-bold bg-rose-600/15 hover:bg-rose-600 hover:text-white text-rose-700 dark:text-rose-300 transition">
              <i class="fa-solid fa-trash"></i>
            </button>
          </div>
        </div>
      `).join('');
    }

    function openMenuEditorModal(menuId) {
      const form = document.getElementById('menu-editor-form');
      form.reset();
      document.getElementById('edit-menu-file').value = '';

      if (menuId) {
        const menu = coffeeMenus.find(m => Number(m.id) === Number(menuId));
        if (!menu) return;
        document.getElementById('menu-editor-title').innerHTML = `<i class="fa-solid fa-pen-to-square text-amber-600"></i><span>แก้ไขเมนู & รูปภาพ (#${menu.id})</span>`;
        document.getElementById('edit-menu-id').value = menu.id;
        document.getElementById('edit-menu-name').value = menu.name;
        document.getElementById('edit-menu-category').value = menu.category;
        document.getElementById('edit-menu-price').value = menu.basePrice;
        document.getElementById('edit-menu-tag').value = menu.tag || 'New';
        document.getElementById('edit-menu-default-type').value = menu.defaultType || 'เย็น';
        document.getElementById('edit-menu-desc').value = menu.desc || '';
        document.getElementById('edit-menu-image-url').value = menu.imageUrl || '';
        updateMenuPreview(menu.imageUrl || '');
      } else {
        document.getElementById('menu-editor-title').innerHTML = `<i class="fa-solid fa-circle-plus text-amber-600"></i><span>เพิ่มเมนูกาแฟใหม่</span>`;
        document.getElementById('edit-menu-id').value = '';
        updateMenuPreview('');
      }

      const modal = document.getElementById('menu-editor-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeMenuEditorModal() {
      const modal = document.getElementById('menu-editor-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function updateMenuPreview(url) {
      const img = document.getElementById('edit-menu-preview-img');
      const icon = document.getElementById('edit-menu-preview-icon');
      if (url && url.trim() !== '') {
        img.src = url.trim();
        img.classList.remove('hidden');
        icon.classList.add('hidden');
      } else {
        img.src = '';
        img.classList.add('hidden');
        icon.classList.remove('hidden');
      }
    }

    function onMenuImageUrlInput() {
      updateMenuPreview(document.getElementById('edit-menu-image-url').value);
    }

    function clearMenuImage() {
      document.getElementById('edit-menu-image-url').value = '';
      document.getElementById('edit-menu-file').value = '';
      updateMenuPreview('');
    }

    function handleMenuImageFile(event) {
      const file = event.target.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = function(e) {
        // ย่อขนาดรูปภาพให้เหมาะกับ Google Sheet cell
        const img = new Image();
        img.onload = function() {
          const canvas = document.createElement('canvas');
          const maxDim = 480;
          let w = img.width, h = img.height;
          if (w > h && w > maxDim) { h = (h * maxDim) / w; w = maxDim; }
          else if (h > maxDim) { w = (w * maxDim) / h; h = maxDim; }
          canvas.width = w;
          canvas.height = h;
          const ctx = canvas.getContext('2d');
          ctx.drawImage(img, 0, 0, w, h);
          const compressedDataUrl = canvas.toDataURL('image/jpeg', 0.75);
          document.getElementById('edit-menu-image-url').value = compressedDataUrl;
          updateMenuPreview(compressedDataUrl);
        };
        img.src = e.target.result;
      };
      reader.readAsDataURL(file);
    }

    function submitMenuEditor(event) {
      event.preventDefault();
      const menuObj = {
        id: document.getElementById('edit-menu-id').value ? Number(document.getElementById('edit-menu-id').value) : 0,
        name: document.getElementById('edit-menu-name').value.trim(),
        category: document.getElementById('edit-menu-category').value,
        basePrice: Number(document.getElementById('edit-menu-price').value) || 50,
        tag: document.getElementById('edit-menu-tag').value,
        defaultType: document.getElementById('edit-menu-default-type').value,
        desc: document.getElementById('edit-menu-desc').value.trim(),
        imageUrl: document.getElementById('edit-menu-image-url').value.trim(),
        icon: 'fa-mug-hot'
      };

      if (!menuObj.name) return;

      Swal.fire({ title: 'กำลังบันทึกข้อมูลเมนู...', allowOutsideClick: false, didOpen: () => Swal.showLoading() });

      if (typeof google !== 'undefined' && google.script && google.script.run) {
        google.script.run
          .withSuccessHandler((res) => {
            if (res && res.success) {
              coffeeMenus = res.menus || coffeeMenus;
              closeMenuEditorModal();
              renderCategoryTabs();
              populateMenuDropdowns();
              renderMenuGrid();
              renderAdminMenuList();
              Swal.fire({ icon: 'success', title: 'สำเร็จ', text: res.message, confirmButtonColor: '#B45309' });
            } else {
              Swal.fire({ icon: 'error', title: 'บันทึกไม่สำเร็จ', text: res ? res.message : 'Error' });
            }
          })
          .withFailureHandler((err) => Swal.fire({ icon: 'error', title: 'เกิดข้อผิดพลาด', text: err.message }))
          .saveMenuItem(menuObj);
      } else {
        // อัปเดตในหน้าเว็บชั่วคราวหากอยู่นอก GAS
        if (menuObj.id > 0) {
          const idx = coffeeMenus.findIndex(m => Number(m.id) === menuObj.id);
          if (idx !== -1) coffeeMenus[idx] = { ...coffeeMenus[idx], ...menuObj };
        } else {
          const nextId = coffeeMenus.reduce((max, m) => Math.max(max, Number(m.id) || 0), 0) + 1;
          coffeeMenus.push({ ...menuObj, id: nextId, tagColor: 'bg-rose-600 text-white' });
        }
        closeMenuEditorModal();
        renderCategoryTabs();
        populateMenuDropdowns();
        renderMenuGrid();
        renderAdminMenuList();
        Swal.fire({ icon: 'success', title: 'อัปเดตเมนูเรียบร้อย', confirmButtonColor: '#B45309' });
      }
    }

    function confirmDeleteMenu(menuId, menuName) {
      Swal.fire({
        title: `ยืนยันการลบเมนู?`,
        text: `ต้องการลบ "${menuName}" ออกจากรายการหรือไม่`,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonText: 'ใช่, ลบเลย',
        cancelButtonText: 'ยกเลิก',
        confirmButtonColor: '#DC2626'
      }).then((result) => {
        if (result.isConfirmed) {
          Swal.fire({ title: 'กำลังลบเมนู...', allowOutsideClick: false, didOpen: () => Swal.showLoading() });
          if (typeof google !== 'undefined' && google.script && google.script.run) {
            google.script.run
              .withSuccessHandler((res) => {
                if (res && res.success) {
                  coffeeMenus = res.menus || coffeeMenus.filter(m => Number(m.id) !== Number(menuId));
                  renderCategoryTabs();
                  populateMenuDropdowns();
                  renderMenuGrid();
                  renderAdminMenuList();
                  Swal.fire({ icon: 'success', title: 'ลบสำเร็จ', text: res.message, confirmButtonColor: '#B45309' });
                } else {
                  Swal.fire({ icon: 'error', title: 'ลบไม่สำเร็จ', text: res ? res.message : 'Error' });
                }
              })
              .withFailureHandler((err) => Swal.fire({ icon: 'error', title: 'เกิดข้อผิดพลาด', text: err.message }))
              .deleteMenuItem(menuId);
          } else {
            coffeeMenus = coffeeMenus.filter(m => Number(m.id) !== Number(menuId));
            renderCategoryTabs();
            populateMenuDropdowns();
            renderMenuGrid();
            renderAdminMenuList();
            Swal.fire({ icon: 'success', title: 'ลบเมนูเรียบร้อย', confirmButtonColor: '#B45309' });
          }
        }
      });
    }

    // ==================== ORDER MODAL & CALCULATION ====================
    function openOrderModal(menuId) {
      const menu = coffeeMenus.find(m => Number(m.id) === Number(menuId)) || coffeeMenus[0];
      if (!menu) return;
      document.getElementById('coffee-order-form').reset();
      document.getElementById('order-menu-select').value = menu.id;
      document.getElementById('order-quantity').value = 1;
      document.getElementById('pickup-detail-box').classList.add('hidden');

      document.querySelectorAll('input[name="drinkType"]').forEach(r => {
        r.checked = (r.value === (menu.defaultType || 'เย็น'));
      });

      updateModalHeaderInfo(menu);
      calculateOrderTotal();

      const modal = document.getElementById('order-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeOrderModal() {
      const modal = document.getElementById('order-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function onMenuSelectChange() {
      const menuId = Number(document.getElementById('order-menu-select').value);
      const menu = coffeeMenus.find(m => Number(m.id) === menuId);
      if (menu) {
        updateModalHeaderInfo(menu);
        calculateOrderTotal();
      }
    }

    function updateModalHeaderInfo(menu) {
      document.getElementById('modal-menu-badge').textContent = `${menu.category} • ${menu.tag}`;
      document.getElementById('modal-menu-desc').textContent = `${menu.name} — ${menu.desc}`;
      const visualEl = document.getElementById('modal-menu-visual');
      if (menu.imageUrl) {
        visualEl.innerHTML = `<img src="${menu.imageUrl}" alt="${menu.name}" class="w-full h-full object-cover">`;
      } else {
        visualEl.innerHTML = `<i class="fa-solid ${menu.icon || 'fa-mug-hot'}"></i>`;
      }
    }

    function adjustQuantity(delta) {
      const qtyInput = document.getElementById('order-quantity');
      let current = parseInt(qtyInput.value, 10) || 1;
      current = Math.min(20, Math.max(1, current + delta));
      qtyInput.value = current;
      calculateOrderTotal();
    }

    function togglePickupDetail() {
      const pickupType = document.querySelector('input[name="pickupType"]:checked').value;
      const detailBox = document.getElementById('pickup-detail-box');
      const detailLabel = document.getElementById('pickup-detail-label');
      const detailInput = document.getElementById('pickup-detail-input');

      if (pickupType === 'รับเองที่เคาน์เตอร์ร้าน') {
        detailBox.classList.add('hidden');
        detailInput.required = false;
        detailInput.value = '';
      } else {
        detailBox.classList.remove('hidden');
        detailInput.required = true;
        detailLabel.innerHTML = pickupType === 'ทานที่ร้าน'
          ? 'ระบุหมายเลขโต๊ะ <span class="text-rose-500">*</span>'
          : 'ระบุสถานที่จัดส่ง / อาคาร / ห้องเรียน <span class="text-rose-500">*</span>';
      }
    }

    function calculateOrderTotal() {
      const menuId = Number(document.getElementById('order-menu-select').value);
      const menu = coffeeMenus.find(m => Number(m.id) === menuId) || coffeeMenus[0] || { basePrice: 50 };
      const basePrice = Number(menu.basePrice) || 50;

      const selectedTypeRadio = document.querySelector('input[name="drinkType"]:checked');
      const typePrice = selectedTypeRadio ? Number(selectedTypeRadio.dataset.price) : 0;
      const typeName = selectedTypeRadio ? selectedTypeRadio.value : 'เย็น';

      let toppingsPrice = 0;
      document.querySelectorAll('input[name="toppings"]:checked').forEach(cb => {
        toppingsPrice += Number(cb.dataset.price) || 0;
      });

      const qty = parseInt(document.getElementById('order-quantity').value, 10) || 1;
      const unitPrice = basePrice + typePrice + toppingsPrice;
      const totalPrice = unitPrice * qty;

      document.getElementById('order-total-price').textContent = totalPrice.toLocaleString();
      document.getElementById('order-price-breakdown').textContent =
        `เริ่มต้น ${basePrice}฿ + ${typeName} ${typePrice}฿ + ท็อปปิ้ง ${toppingsPrice}฿ (แก้วละ ${unitPrice}฿ x ${qty} แก้ว)`;

      return totalPrice;
    }

    function submitCoffeeOrder(event) {
      event.preventDefault();
      const customerName = document.getElementById('customer-name').value.trim();
      const phone = document.getElementById('customer-phone').value.trim();
      const pickupType = document.querySelector('input[name="pickupType"]:checked').value;
      const pickupDetail = document.getElementById('pickup-detail-input').value.trim();

      if (!customerName) {
        Swal.fire({ icon: 'warning', title: 'ข้อมูลไม่ครบถ้วน', text: 'กรุณากรอกชื่อผู้สั่งซื้อเพื่อใช้เรียกคิว', confirmButtonColor: '#B45309' });
        return;
      }
      if (!/^\d{10}$/.test(phone)) {
        Swal.fire({ icon: 'warning', title: 'เบอร์โทรศัพท์ไม่ถูกต้อง', text: 'กรุณากรอกเบอร์โทรศัพท์เป็นตัวเลข 10 หลักเท่านั้น', confirmButtonColor: '#B45309' });
        return;
      }
      if (pickupType !== 'รับเองที่เคาน์เตอร์ร้าน' && !pickupDetail) {
        Swal.fire({ icon: 'warning', title: 'กรุณาระบุจุดรับสินค้า', text: 'โปรดระบุหมายเลขโต๊ะหรือสถานที่จัดส่งให้ครบถ้วน', confirmButtonColor: '#B45309' });
        return;
      }

      const menuId = Number(document.getElementById('order-menu-select').value);
      const menu = coffeeMenus.find(m => Number(m.id) === menuId);
      const drinkType = document.querySelector('input[name="drinkType"]:checked').value;
      const sweetness = document.querySelector('input[name="sweetness"]:checked').value;
      const toppings = Array.from(document.querySelectorAll('input[name="toppings"]:checked')).map(cb => cb.value);
      const quantity = parseInt(document.getElementById('order-quantity').value, 10) || 1;
      const totalPrice = calculateOrderTotal();
      const note = document.getElementById('order-note').value.trim();
      const pickupMethod = pickupType === 'รับเองที่เคาน์เตอร์ร้าน' ? pickupType : `${pickupType} (${pickupDetail})`;

      const orderPayload = {
        customerName, phone, menuName: menu.name, drinkType, sweetness,
        toppings, quantity, totalPrice, pickupMethod, note
      };

      Swal.fire({ title: 'กำลังส่งออเดอร์ให้บาริสต้า...', allowOutsideClick: false, didOpen: () => Swal.showLoading() });

      if (typeof google !== 'undefined' && google.script && google.script.run) {
        google.script.run
          .withSuccessHandler((res) => {
            if (res && res.success) {
              closeOrderModal();
              allOrders.unshift(res.order);
              renderMenuGrid();
              renderQueueList();
              if (isAdminLoggedIn) updateAdminDashboard();

              Swal.fire({
                icon: 'success',
                title: `สั่งซื้อสำเร็จ! คิวของคุณคือ ${res.order.orderId}`,
                html: `
                  <div class="text-left text-sm bg-amber-50 dark:bg-stone-800 p-4 rounded-2xl border border-amber-300 space-y-1.5 mt-2">
                    <div class="flex justify-between font-bold text-base text-amber-800 border-b border-amber-200 pb-1.5">
                      <span>เลขที่ออเดอร์:</span>
                      <span class="text-lg text-amber-600">${res.order.orderId}</span>
                    </div>
                    <div><strong>ผู้สั่ง:</strong> ${res.order.customerName} (${res.order.phone})</div>
                    <div><strong>เมนู:</strong> ${res.order.menuName} (${res.order.drinkType})</div>
                    <div><strong>ความหวาน:</strong> ${res.order.sweetness}</div>
                    <div><strong>ท็อปปิ้ง:</strong> ${res.order.toppings}</div>
                    <div><strong>จำนวน:</strong> ${res.order.quantity} แก้ว</div>
                    <div><strong>การรับสินค้า:</strong> ${res.order.pickupMethod}</div>
                    <div class="flex justify-between font-extrabold text-base text-emerald-700 pt-1.5 border-t border-amber-200">
                      <span>ยอดชำระสุทธิ:</span>
                      <span>${res.order.totalPrice.toLocaleString()} บาท</span>
                    </div>
                  </div>
                `,
                confirmButtonText: 'รับทราบ / เก็บใบเสร็จ',
                confirmButtonColor: '#B45309'
              });
            } else {
              Swal.fire({ icon: 'error', title: 'เกิดข้อผิดพลาด', text: res ? res.message : 'ไม่สามารถบันทึกข้อมูลได้' });
            }
          })
          .withFailureHandler((err) => Swal.fire({ icon: 'error', title: 'การเชื่อมต่อขัดข้อง', text: err.message }))
          .submitOrder(orderPayload);
      } else {
        Swal.fire({ icon: 'error', title: 'ไม่พบการเชื่อมต่อ Google Apps Script', text: 'กรุณาเปิดใช้งานผ่าน Web App URL ที่ Deploy แล้ว' });
      }
    }

    // ==================== QUEUE MODAL ====================
    function openQueueModal() {
      renderQueueList();
      const modal = document.getElementById('queue-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeQueueModal() {
      const modal = document.getElementById('queue-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function renderQueueList() {
      const container = document.getElementById('queue-list-container');
      const query = (document.getElementById('queue-search-input').value || '').trim().toLowerCase();
      let list = query
        ? allOrders.filter(o => String(o.phone).includes(query) || String(o.orderId).toLowerCase().includes(query) || String(o.customerName).toLowerCase().includes(query))
        : allOrders.slice(0, 15);

      if (list.length === 0) {
        container.innerHTML = `<div class="text-center py-8 text-stone-500"><i class="fa-solid fa-mug-hot text-3xl mb-2 opacity-50"></i><p class="text-sm">ไม่พบรายการคิวออเดอร์ในระบบ</p></div>`;
        return;
      }

      container.innerHTML = list.map(o => `
        <div class="p-4 rounded-2xl bg-white/80 dark:bg-stone-900/80 border border-stone-200 dark:border-stone-700 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <div class="flex items-center gap-2">
              <span class="px-2.5 py-0.5 rounded-lg bg-stone-800 text-amber-300 font-extrabold text-xs">${o.orderId}</span>
              <span class="font-bold text-sm text-stone-800 dark:text-amber-100">${o.customerName}</span>
              <span class="text-xs text-stone-500">(${maskPhone(o.phone)})</span>
            </div>
            <div class="text-xs sm:text-sm font-semibold text-amber-800 dark:text-amber-300 mt-1">${o.menuName} • ${o.drinkType} • ${o.quantity} แก้ว</div>
            <div class="text-[11px] text-stone-500 mt-0.5">สั่งเมื่อ: ${o.timestamp} | ${o.pickupMethod}</div>
          </div>
          <div class="flex sm:flex-col items-center sm:items-end justify-between gap-1">
            <span class="px-3 py-1 rounded-full text-xs font-bold ${getStatusBadgeClass(o.status)}">${o.status}</span>
            <span class="text-xs font-bold text-stone-700 dark:text-stone-300">${Number(o.totalPrice).toLocaleString()} บาท</span>
          </div>
        </div>
      `).join('');
    }

    function maskPhone(phone) {
      const s = String(phone || '');
      return s.length === 10 ? s.slice(0, 3) + '-XXX-' + s.slice(6) : s;
    }

    // ==================== ADMIN AUTH & DASHBOARD ====================
    function handleAdminButton() {
      if (isAdminLoggedIn) switchView('admin');
      else openAdminLoginModal();
    }

    function openAdminLoginModal() {
      Swal.fire({
        title: '<span class="text-xl font-extrabold">เข้าสู่ระบบผู้ดูแล (Admin / Barista)</span>',
        html: `
          <div class="text-left space-y-3 mt-2">
            <div>
              <label class="block text-xs font-bold mb-1">ชื่อผู้ใช้ (Username)</label>
              <input id="swal-admin-user" type="text" placeholder="กรอกชื่อผู้ใช้" class="w-full px-3.5 py-2.5 rounded-xl border border-stone-300 text-sm">
            </div>
            <div>
              <label class="block text-xs font-bold mb-1">รหัสผ่าน (Password)</label>
              <div class="relative">
                <input id="swal-admin-pass" type="password" placeholder="กรอกรหัสผ่าน" class="w-full px-3.5 py-2.5 pr-10 rounded-xl border border-stone-300 text-sm">
                <button type="button" onclick="toggleSwalPassword()" class="absolute right-3 top-1/2 -translate-y-1/2 text-stone-500">
                  <i id="swal-eye-icon" class="fa-solid fa-eye"></i>
                </button>
              </div>
            </div>
          </div>
        `,
        showCancelButton: true,
        confirmButtonText: '<i class="fa-solid fa-right-to-bracket mr-1"></i> เข้าสู่ระบบ',
        cancelButtonText: 'ยกเลิก',
        confirmButtonColor: '#B45309',
        preConfirm: () => {
          const user = document.getElementById('swal-admin-user').value.trim();
          const pass = document.getElementById('swal-admin-pass').value.trim();
          if (user === 'admin' && pass === '1234') return true;
          Swal.showValidationMessage('ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง (ทดลอง: admin / 1234)');
          return false;
        }
      }).then((result) => {
        if (result.isConfirmed) {
          isAdminLoggedIn = true;
          document.getElementById('admin-btn-label').textContent = 'แดชบอร์ด Admin';
          switchView('admin');
          Swal.fire({ toast: true, position: 'top-end', icon: 'success', title: 'เข้าสู่ระบบ Admin สำเร็จ', showConfirmButton: false, timer: 1800 });
        }
      });
    }

    function toggleSwalPassword() {
      const input = document.getElementById('swal-admin-pass');
      const icon = document.getElementById('swal-eye-icon');
      if (input.type === 'password') { input.type = 'text'; icon.className = 'fa-solid fa-eye-slash'; }
      else { input.type = 'password'; icon.className = 'fa-solid fa-eye'; }
    }

    function logoutAdmin() {
      isAdminLoggedIn = false;
      document.getElementById('admin-btn-label').textContent = 'Admin';
      switchView('customer');
    }

    function switchView(viewName) {
      const customerSec = document.getElementById('customer-view');
      const adminSec = document.getElementById('admin-view');
      if (viewName === 'admin' && isAdminLoggedIn) {
        customerSec.classList.add('hidden');
        adminSec.classList.remove('hidden');
        updateAdminDashboard();
      } else {
        adminSec.classList.add('hidden');
        customerSec.classList.remove('hidden');
        renderMenuGrid();
      }
      scrollToTop();
    }

    function handleAdminAvatarChange(event) {
      const file = event.target.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('admin-avatar-img').src = e.target.result;
        localStorage.setItem('coffee_admin_avatar_2026', e.target.result);
      };
      reader.readAsDataURL(file);
    }

    function loadSavedAdminAvatar() {
      const savedAvatar = localStorage.getItem('coffee_admin_avatar_2026');
      if (savedAvatar) document.getElementById('admin-avatar-img').src = savedAvatar;
    }

    function updateAdminDashboard() {
      calculateAdminKPIs();
      renderAdminMenuList();
      renderAdminTable();
      updateAdminCharts();
    }

    function calculateAdminKPIs() {
      let pending = 0, brewing = 0, completed = 0, totalCups = 0, totalRevenue = 0;
      allOrders.forEach(o => {
        if (o.status === 'รอดำเนินการ') pending++;
        else if (o.status === 'กำลังชง') brewing++;
        else if (o.status === 'เสร็จสิ้น') completed++;
        if (o.status !== 'ยกเลิก') {
          totalCups += Number(o.quantity) || 0;
          totalRevenue += Number(o.totalPrice) || 0;
        }
      });
      document.getElementById('kpi-total-orders').textContent = allOrders.length.toLocaleString();
      document.getElementById('kpi-pending').textContent = pending.toLocaleString();
      document.getElementById('kpi-brewing').textContent = brewing.toLocaleString();
      document.getElementById('kpi-completed').textContent = completed.toLocaleString();
      document.getElementById('kpi-total-cups').textContent = totalCups.toLocaleString();
      document.getElementById('kpi-total-revenue').textContent = '฿' + totalRevenue.toLocaleString();
    }

    function getStatusBadgeClass(status) {
      switch (status) {
        case 'รอดำเนินการ': return 'bg-amber-500/20 text-amber-800 dark:text-amber-300 border border-amber-500/40';
        case 'กำลังชง': return 'bg-sky-500/20 text-sky-800 dark:text-sky-300 border border-sky-500/40';
        case 'เสร็จสิ้น': return 'bg-emerald-500/20 text-emerald-800 dark:text-emerald-300 border border-emerald-500/40';
        case 'ยกเลิก': return 'bg-rose-500/20 text-rose-800 dark:text-rose-300 border border-rose-500/40';
        default: return 'bg-stone-500/20 text-stone-700';
      }
    }

    function renderAdminTable() {
      const tbody = document.getElementById('admin-orders-tbody');
      const search = (document.getElementById('admin-search').value || '').toLowerCase().trim();
      const filterMenu = document.getElementById('admin-filter-menu').value;
      const filterType = document.getElementById('admin-filter-type').value;
      const filterStatus = document.getElementById('admin-filter-status').value;

      const filtered = allOrders.filter(o => {
        const matchSearch = !search ||
          String(o.orderId).toLowerCase().includes(search) ||
          String(o.customerName).toLowerCase().includes(search) ||
          String(o.phone).includes(search);
        return matchSearch && (!filterMenu || o.menuName === filterMenu) && (!filterType || o.drinkType === filterType) && (!filterStatus || o.status === filterStatus);
      });

      if (filtered.length === 0) {
        tbody.innerHTML = `<tr><td colspan="10" class="py-10 text-center text-stone-500">ไม่พบรายการออเดอร์ตามเงื่อนไขที่กรอง</td></tr>`;
        return;
      }

      tbody.innerHTML = filtered.map(o => `
        <tr class="hover:bg-amber-500/5 transition">
          <td class="py-3 px-3 font-extrabold text-amber-800 dark:text-amber-300 whitespace-nowrap">${o.orderId}</td>
          <td class="py-3 px-3 text-xs whitespace-nowrap">${o.timestamp}</td>
          <td class="py-3 px-3"><div class="font-bold">${o.customerName}</div><div class="text-xs text-stone-500">${o.phone}</div></td>
          <td class="py-3 px-3 font-semibold">${o.menuName}</td>
          <td class="py-3 px-3 whitespace-nowrap"><span class="px-2 py-0.5 rounded-lg text-xs font-bold bg-stone-200 dark:bg-stone-800">${o.drinkType}</span><div class="text-[11px] text-stone-500 mt-0.5">${o.sweetness}</div></td>
          <td class="py-3 px-3 text-xs max-w-[180px]"><div>${o.toppings}</div>${o.note && o.note !== '-' ? `<div class="text-rose-600 font-semibold mt-0.5">หมายเหตุ: ${o.note}</div>` : ''}</td>
          <td class="py-3 px-3 text-xs">${o.pickupMethod}</td>
          <td class="py-3 px-3 text-center font-bold">${o.quantity}</td>
          <td class="py-3 px-3 text-right font-extrabold text-emerald-700 dark:text-emerald-400 whitespace-nowrap">${Number(o.totalPrice).toLocaleString()} ฿</td>
          <td class="py-3 px-3 text-center whitespace-nowrap">
            <select onchange="changeOrderStatus('${o.orderId}', this.value)" class="px-2.5 py-1.5 rounded-xl text-xs font-bold cursor-pointer ${getStatusBadgeClass(o.status)}">
              <option value="รอดำเนินการ" ${o.status === 'รอดำเนินการ' ? 'selected' : ''}>🟡 รอดำเนินการ</option>
              <option value="กำลังชง" ${o.status === 'กำลังชง' ? 'selected' : ''}>🔵 กำลังชง</option>
              <option value="เสร็จสิ้น" ${o.status === 'เสร็จสิ้น' ? 'selected' : ''}>🟢 เสร็จสิ้น</option>
              <option value="ยกเลิก" ${o.status === 'ยกเลิก' ? 'selected' : ''}>🔴 ยกเลิก</option>
            </select>
          </td>
        </tr>
      `).join('');
    }

    function changeOrderStatus(orderId, newStatus) {
      Swal.fire({ title: `กำลังอัปเดตสถานะ ${orderId}...`, allowOutsideClick: false, didOpen: () => Swal.showLoading() });
      if (typeof google !== 'undefined' && google.script && google.script.run) {
        google.script.run
          .withSuccessHandler((res) => {
            if (res && res.success) {
              const target = allOrders.find(o => o.orderId === orderId);
              if (target) { target.status = newStatus; target.updatedAt = res.updatedAt; }
              updateAdminDashboard();
              renderMenuGrid();
              Swal.fire({ toast: true, position: 'top-end', icon: 'success', title: res.message, showConfirmButton: false, timer: 1800 });
            }
          })
          .updateOrderStatus(orderId, newStatus);
      }
    }

    function updateAdminCharts() {
      const isDark = document.documentElement.classList.contains('dark');
      const textColor = isDark ? '#F5EBE0' : '#2C1A12';
      const gridColor = isDark ? 'rgba(255,255,255,0.08)' : 'rgba(0,0,0,0.06)';

      const menuLabels = coffeeMenus.map(m => m.name.split(' (')[0]);
      const menuCounts = coffeeMenus.map(m =>
        allOrders.filter(o => o.menuName === m.name && o.status !== 'ยกเลิก').reduce((sum, o) => sum + (Number(o.quantity) || 0), 0)
      );

      if (chartInstances.menu) chartInstances.menu.destroy();
      chartInstances.menu = new Chart(document.getElementById('menuBarChart'), {
        type: 'bar',
        data: { labels: menuLabels, datasets: [{ label: 'จำนวนแก้ว', data: menuCounts, backgroundColor: '#D97706', borderRadius: 8 }] },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } }, scales: { x: { ticks: { color: textColor, font: { size: 10, family: 'Kanit' } }, grid: { display: false } }, y: { beginAtZero: true, ticks: { color: textColor, stepSize: 1 }, grid: { color: gridColor } } } }
      });

      const statusLabels = ['รอดำเนินการ', 'กำลังชง', 'เสร็จสิ้น', 'ยกเลิก'];
      const statusCounts = statusLabels.map(st => allOrders.filter(o => o.status === st).length);

      if (chartInstances.status) chartInstances.status.destroy();
      chartInstances.status = new Chart(document.getElementById('statusDoughnutChart'), {
        type: 'doughnut',
        data: { labels: statusLabels, datasets: [{ data: statusCounts, backgroundColor: ['#F59E0B', '#0EA5E9', '#10B981', '#F43F5E'], borderWidth: 2, borderColor: isDark ? '#221813' : '#FFFFFF' }] },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom', labels: { color: textColor, font: { family: 'Kanit', size: 12 } } } } }
      });

      const typeLabels = ['ร้อน', 'เย็น', 'ปั่น'];
      const typeRevenues = typeLabels.map(tp =>
        allOrders.filter(o => o.drinkType === tp && o.status !== 'ยกเลิก').reduce((sum, o) => sum + (Number(o.totalPrice) || 0), 0)
      );

      if (chartInstances.type) chartInstances.type.destroy();
      chartInstances.type = new Chart(document.getElementById('typeRevenueChart'), {
        type: 'bar',
        data: { labels: ['ร้อน (Hot)', 'เย็น (Iced)', 'ปั่น (Frappe)'], datasets: [{ label: 'ยอดขาย (บาท)', data: typeRevenues, backgroundColor: ['#EA580C', '#0284C7', '#7C3AED'], borderRadius: 10 }] },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } }, scales: { x: { ticks: { color: textColor, font: { family: 'Kanit', size: 12 } }, grid: { display: false } }, y: { beginAtZero: true, ticks: { color: textColor }, grid: { color: gridColor } } } }
      });
    }

    function exportOrdersToCSV() {
      if (allOrders.length === 0) { Swal.fire({ icon: 'info', title: 'ไม่มีข้อมูลสำหรับส่งออก' }); return; }
      const headers = ['OrderID', 'Timestamp', 'CustomerName', 'Phone', 'MenuName', 'DrinkType', 'Sweetness', 'Toppings', 'Quantity', 'TotalPrice', 'PickupMethod', 'Note', 'Status', 'UpdatedAt'];
      const rows = allOrders.map(o => [o.orderId, o.timestamp, o.customerName, `"${o.phone}"`, o.menuName, o.drinkType, o.sweetness, `"${o.toppings}"`, o.quantity, o.totalPrice, `"${o.pickupMethod}"`, `"${o.note}"`, o.status, o.updatedAt]);
      const blob = new Blob(['\uFEFF' + [headers.join(','), ...rows.map(r => r.join(','))].join('\n')], { type: 'text/csv;charset=utf-8;' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `CoffeeOrders_2026_${getLocalTodayBE().replace(/\//g, '-')}.csv`;
      a.click();
      URL.revokeObjectURL(url);
    }

    function toggleFabMenu() {
      const menu = document.getElementById('fab-menu');
      const icon = document.getElementById('fab-icon');
      const isHidden = menu.classList.contains('hidden');
      menu.classList.toggle('hidden', !isHidden);
      menu.classList.toggle('flex', isHidden);
      icon.className = isHidden ? 'fa-solid fa-xmark' : 'fa-solid fa-bolt';
    }

    function scrollToTop() {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
  </script>
</body>
</html>
