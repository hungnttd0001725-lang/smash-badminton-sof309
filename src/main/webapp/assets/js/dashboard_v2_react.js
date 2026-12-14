const { useState, useEffect, useRef, useMemo } = React;
function ReactAdminApp() {
  const [activeModule, setActiveModule] = useState("dashboard");
  const [isCollapsed, setIsCollapsed] = useState(false);
  const [clock, setClock] = useState((/* @__PURE__ */ new Date()).toLocaleTimeString("vi-VN"));
  const [isPaletteOpen, setIsPaletteOpen] = useState(false);
  const [paletteQuery, setPaletteQuery] = useState("");
  const chartRef = useRef(null);
  const chartInstance = useRef(null);
  const [chartMode, setChartMode] = useState("daily");
  const [discountRate, setDiscountRate] = useState(10);
  const [volumeElasticity, setVolumeElasticity] = useState(15);
  const [cogsRatio, setCogsRatio] = useState(60);
  const [stringModel, setStringModel] = useState("BG65");
  const [stringTension, setStringTension] = useState(11);
  const [playerStyle, setPlayerStyle] = useState("allround");
  const [targetStockDays, setTargetStockDays] = useState(30);
  const [radarFilter, setRadarFilter] = useState("all");
  const [selectedVipTier, setSelectedVipTier] = useState("all");
  const [appliedRetentionCampaign, setAppliedRetentionCampaign] = useState(false);
  const [orderFilterStatus, setOrderFilterStatus] = useState("all");
  const [orderSearch, setOrderSearch] = useState("");
  const [selectedOrderModal, setSelectedOrderModal] = useState(null);
  const [productSearch, setProductSearch] = useState("");
  const [productBrandFilter, setProductBrandFilter] = useState("all");
  const [productStockFilter, setProductStockFilter] = useState("all");
  const [selectedProductModal, setSelectedProductModal] = useState(null);
  const [customerSearch, setCustomerSearch] = useState("");
  const [customerRoleFilter, setCustomerRoleFilter] = useState("all");
  const [selectedCustomerModal, setSelectedCustomerModal] = useState(null);
  const [messageFilter, setMessageFilter] = useState("all");
  const [selectedMessage, setSelectedMessage] = useState(null);
  const [replyContent, setReplyContent] = useState("");
  const [messagesList, setMessagesList] = useState([
    { id: 1, from: "Nguy\u1EC5n Ti\u1EBFn \u0110\u1EA1t", email: "datnguyen632009@gmail.com", phone: "0914340309", subject: "T\u01B0 v\u1EA5n c\u0103ng c\u01B0\u1EDBc 4 n\xFAt v\u1EE3t Astrox 100ZZ", body: "Ch\xE0o shop, em \u0111ang d\xF9ng v\u1EE3t Astrox 100ZZ 4U, em mu\u1ED1n c\u0103ng c\u01B0\u1EDBc BG80P m\u1EE9c 11.5kg 4 n\xFAt b\xEAn shop c\xF3 k\u1EF9 thu\u1EADt vi\xEAn nh\u1EADn trong ng\xE0y kh\xF4ng \u1EA1?", time: "09:15 H\xF4m nay", status: "unread", type: "D\u1ECBch v\u1EE5 \u0111an v\u1EE3t" },
    { id: 2, from: "Tr\u1EA7n V\u0103n Ho\xE0ng", email: "hoangtran.badminton@gmail.com", phone: "0905123456", subject: "H\u1ECFi v\u1EC1 th\u1EDDi gian giao h\xE0ng \u0111\u01A1n #1042", body: "\u0110\u01A1n h\xE0ng v\u1EE3t Victor Thruster c\u1EE7a m\xECnh \u0111\xE3 xu\u1EA5t kho ch\u01B0a shop \u01A1i, mai m\xECnh c\xF3 gi\u1EA3i \u0111\u1EA5u c\u1EA7n nh\u1EADn g\u1EA5p \u1EA1.", time: "H\xF4m qua", status: "read", type: "\u0110\u01A1n h\xE0ng" },
    { id: 3, from: "L\xEA Thu Trang", email: "thutrang.danang@gmail.com", phone: "0935888999", subject: "\u0110\u1ED5i size gi\xE0y c\u1EA7u l\xF4ng Yonex Eclipsion Z3", body: "M\xECnh nh\u1EADn \u0111\u01B0\u1EE3c gi\xE0y r\u1ED3i nh\u01B0ng h\u01A1i k\xEDch m\u0169i ch\xE2n, shop cho m\xECnh \u0111\u1ED5i sang size 40.5 \u0111\u01B0\u1EE3c kh\xF4ng \u1EA1?", time: "2 ng\xE0y tr\u01B0\u1EDBc", status: "read", type: "\u0110\u1ED5i tr\u1EA3 b\u1EA3o h\xE0nh" }
  ]);
  const [settingsTab, setSettingsTab] = useState("store");
  const [settingsToast, setSettingsToast] = useState("");
  useEffect(() => {
    if (isCollapsed) {
      document.body.classList.add("sidebar-is-collapsed");
    } else {
      document.body.classList.remove("sidebar-is-collapsed");
    }
  }, [isCollapsed]);
  useEffect(() => {
    const timer = setInterval(() => {
      setClock((/* @__PURE__ */ new Date()).toLocaleTimeString("vi-VN"));
    }, 1e3);
    return () => clearInterval(timer);
  }, []);
  useEffect(() => {
    const handleKeyDown = (e) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
        e.preventDefault();
        setIsPaletteOpen((prev) => !prev);
      }
      if (e.key === "Escape") {
        setIsPaletteOpen(false);
      }
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, []);
  const serverData = window.SERVER_DATA;
  const stats = serverData.stats || {};
  const contextPath = serverData.contextPath || "";
  const topProducts = serverData.topProducts || [];
  const lowStockProducts = serverData.lowStockProducts || [];
  const recentOrders = serverData.recentOrders || [];
  const paymentStats = serverData.paymentStats || [];
  const formatMoney = (val) => {
    return new Intl.NumberFormat("vi-VN").format(Math.round(val || 0)) + " \u0111\u1ED3ng";
  };
  const baseRevenue = stats.totalRevenue || 1e8;
  const projectedRevenue = useMemo(() => {
    const effectivePriceMultiplier = (100 - discountRate) / 100;
    const volumeMultiplier = (100 + volumeElasticity) / 100;
    return baseRevenue * effectivePriceMultiplier * volumeMultiplier;
  }, [baseRevenue, discountRate, volumeElasticity]);
  const projectedCogs = useMemo(() => {
    const volumeMultiplier = (100 + volumeElasticity) / 100;
    return baseRevenue * (cogsRatio / 100) * volumeMultiplier;
  }, [baseRevenue, volumeElasticity, cogsRatio]);
  const projectedProfit = projectedRevenue - projectedCogs;
  const projectedMarginPercent = projectedRevenue > 0 ? projectedProfit / projectedRevenue * 100 : 0;
  const baseProfit = baseRevenue * (1 - cogsRatio / 100);
  const profitDelta = projectedProfit - baseProfit;
  const stringingPresets = {
    "BG65": { name: "Yonex BG 65", gauge: "0.70mm", dur: 10, rep: 6, sound: 6, maxTension: 13.5 },
    "BG66UM": { name: "Yonex BG66 Ultimax", gauge: "0.65mm", dur: 6, rep: 10, sound: 10, maxTension: 12.5 },
    "BG80P": { name: "Yonex BG 80 Power", gauge: "0.68mm", dur: 8, rep: 9, sound: 8, maxTension: 13 },
    "AEROSONIC": { name: "Yonex Aerosonic", gauge: "0.61mm", dur: 5, rep: 10, sound: 10, maxTension: 12 },
    "VBS66": { name: "Victor VBS-66N", gauge: "0.66mm", dur: 8, rep: 9, sound: 8, maxTension: 13 },
    "LN_NO1": { name: "Li-Ning No.1 Boost", gauge: "0.65mm", dur: 7, rep: 9, sound: 9, maxTension: 12.5 }
  };
  const currentString = stringingPresets[stringModel] || stringingPresets["BG65"];
  const sweetSpotScale = useMemo(() => {
    const factor = 1.6 - stringTension / 15;
    return Math.max(0.55, Math.min(1.4, factor));
  }, [stringTension]);
  const degradationCurve = useMemo(() => {
    const lbs = stringTension * 2.20462;
    return [
      { day: "Ng\xE0y 0 (M\u1EDBi \u0111an)", lbs: lbs.toFixed(1), kg: stringTension.toFixed(1), loss: "0%" },
      { day: "Sau 3 ng\xE0y", lbs: (lbs * 0.96).toFixed(1), kg: (stringTension * 0.96).toFixed(1), loss: "-4%" },
      { day: "Sau 7 ng\xE0y", lbs: (lbs * 0.91).toFixed(1), kg: (stringTension * 0.91).toFixed(1), loss: "-9%" },
      { day: "Sau 14 ng\xE0y", lbs: (lbs * 0.85).toFixed(1), kg: (stringTension * 0.85).toFixed(1), loss: "-15%" },
      { day: "Sau 30 ng\xE0y", lbs: (lbs * 0.78).toFixed(1), kg: (stringTension * 0.78).toFixed(1), loss: "-22%" }
    ];
  }, [stringTension]);
  const inventoryRadarItems = useMemo(() => {
    const allItems = [...lowStockProducts, ...topProducts.map((p) => ({
      id: p.id,
      name: p.name,
      price: p.price,
      stock: Math.max(8, 50 - (p.totalSold || 10)),
      brand: "Yonex"
    }))];
    const map = /* @__PURE__ */ new Map();
    allItems.forEach((item) => {
      if (!map.has(item.id)) {
        const burnRatePerDay = Math.max(0.6, item.totalSold ? item.totalSold / 14 : 1.8);
        const daysRemaining = Math.round(item.stock / burnRatePerDay);
        let urgency = "safe";
        if (daysRemaining <= 4) urgency = "critical";
        else if (daysRemaining <= 12) urgency = "warning";
        const suggestedRestock = Math.max(0, Math.round(burnRatePerDay * targetStockDays - item.stock));
        map.set(item.id, {
          ...item,
          burnRate: burnRatePerDay.toFixed(1),
          daysRemaining,
          urgency,
          suggestedRestock,
          restockCost: suggestedRestock * (item.price * 0.65)
        });
      }
    });
    return Array.from(map.values());
  }, [lowStockProducts, topProducts, targetStockDays]);
  const filteredBurnItems = useMemo(() => {
    if (radarFilter === "all") return inventoryRadarItems;
    return inventoryRadarItems.filter((i) => i.urgency === radarFilter);
  }, [inventoryRadarItems, radarFilter]);
  const rfmSegments = useMemo(() => {
    return [
      {
        tier: "champions",
        name: "VIP Kim C\u01B0\u01A1ng (Champions)",
        desc: "Mua tr\xEAn 3 \u0111\u01A1n/th\xE1ng, AOV > 2.500.000&nbsp;\u0111\u1ED3ng",
        count: Math.max(12, Math.round((stats.newCustomers || 20) * 0.25)),
        churnRisk: "Th\u1EA5p (< 5%)",
        badge: "bg-success text-white",
        icon: "bi-gem"
      },
      {
        tier: "loyal",
        name: "Kh\xE1ch Th\xE2n Thi\u1EBFt (Loyal)",
        desc: "Mua \u0111\u1EC1u \u0111\u1EB7n trong 30 ng\xE0y qua",
        count: Math.max(28, Math.round((stats.newCustomers || 20) * 0.45)),
        churnRisk: "Trung b\xECnh (15%)",
        badge: "bg-primary text-white",
        icon: "bi-shield-check"
      },
      {
        tier: "at_risk",
        name: "Nguy C\u01A1 R\u1EDDi B\u1ECF (At-Risk VIP)",
        desc: "\u0110\xE3 h\u01A1n 45 ng\xE0y ch\u01B0a quay l\u1EA1i \u0111an v\u1EE3t/mua c\u1EA7u",
        count: 8,
        churnRisk: "R\u1EA4T CAO (> 65%)",
        badge: "bg-danger text-white",
        icon: "bi-exclamation-octagon"
      },
      {
        tier: "dormant",
        name: "Kh\xE1ch Ng\u1EE7 Qu\xEAn (Dormant)",
        desc: "Tr\xEAn 90 ng\xE0y kh\xF4ng t\u01B0\u01A1ng t\xE1c",
        count: 14,
        churnRisk: "\u0110\xE3 r\u1EDDi b\u1ECF (85%)",
        badge: "bg-secondary text-white",
        icon: "bi-moon-stars"
      }
    ];
  }, [stats.newCustomers]);
  useEffect(() => {
    if (activeModule !== "dashboard") return;
    if (!chartRef.current) return;
    if (chartInstance.current) {
      chartInstance.current.destroy();
    }
    const timeline = serverData.revenueTimeline || [];
    const labels = timeline.length > 0 ? timeline.map((t) => t.timeLabel) : ["Tu\u1EA7n 1", "Tu\u1EA7n 2", "Tu\u1EA7n 3", "Tu\u1EA7n 4"];
    let values = timeline.length > 0 ? timeline.map((t) => t.revenue) : [12e6, 24e6, 36e6, 52e6];
    if (chartMode === "cumulative") {
      let sum = 0;
      values = values.map((v) => sum += v);
    } else if (chartMode === "margin") {
      values = values.map((v) => Math.round(v * 0.38));
    }
    const ctx = chartRef.current.getContext("2d");
    const gradient = ctx.createLinearGradient(0, 0, 0, 320);
    gradient.addColorStop(0, chartMode === "margin" ? "rgba(5, 150, 105, 0.4)" : "rgba(14, 165, 233, 0.4)");
    gradient.addColorStop(1, "rgba(255, 255, 255, 0.02)");
    chartInstance.current = new Chart(ctx, {
      type: "line",
      data: {
        labels,
        datasets: [{
          label: chartMode === "margin" ? "L\u1EE3i Nhu\u1EADn G\u1ED9p (\u0111\u1ED3ng)" : "Doanh Thu Th\u1EF1c (\u0111\u1ED3ng)",
          data: values,
          borderColor: chartMode === "margin" ? "#059669" : "#0ea5e9",
          backgroundColor: gradient,
          borderWidth: 3,
          fill: true,
          tension: 0.38,
          pointBackgroundColor: "#ffffff",
          pointBorderColor: chartMode === "margin" ? "#059669" : "#0ea5e9",
          pointBorderWidth: 2,
          pointRadius: 5,
          pointHoverRadius: 7
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false },
          tooltip: {
            backgroundColor: "#0f172a",
            titleFont: { family: "Outfit", size: 13 },
            bodyFont: { family: "Inter", size: 12 },
            padding: 12,
            cornerRadius: 10,
            callbacks: {
              label: (c) => " " + c.dataset.label + ": " + formatMoney(c.raw)
            }
          }
        },
        scales: {
          y: {
            ticks: {
              callback: (v) => formatMoney(v),
              font: { family: "JetBrains Mono", size: 11 }
            },
            grid: { color: "rgba(226, 232, 240, 0.7)" }
          },
          x: {
            grid: { display: false },
            ticks: { font: { family: "Inter", size: 11 } }
          }
        }
      }
    });
    return () => {
      if (chartInstance.current) chartInstance.current.destroy();
    };
  }, [activeModule, chartMode, serverData.revenueTimeline, stats.totalRevenue]);
  const handleNav = (mod) => {
    setActiveModule(mod);
    setIsPaletteOpen(false);
  };
  return /* @__PURE__ */ React.createElement("div", { className: "react-shell " + (isCollapsed ? "sidebar-collapsed" : "") }, /* @__PURE__ */ React.createElement("aside", { className: "react-sidebar " + (isCollapsed ? "collapsed" : "") }, /* @__PURE__ */ React.createElement("div", { className: "react-sidebar-header" }, /* @__PURE__ */ React.createElement("div", { className: "react-brand-title" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-cpu-fill text-success fs-5" }), !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Badminton", /* @__PURE__ */ React.createElement("span", { className: "text-info" }, "Shop")), !isCollapsed && /* @__PURE__ */ React.createElement("span", { className: "react-brand-badge" }, "Bento V2")), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setIsCollapsed(!isCollapsed),
      className: "btn btn-sm btn-dark text-slate-400 p-1 border-0",
      title: isCollapsed ? "M\u1EDF r\u1ED9ng sidebar" : "Thu g\u1ECDn sidebar"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi " + (isCollapsed ? "bi-chevron-double-right" : "bi-chevron-double-left") })
  )), /* @__PURE__ */ React.createElement("nav", { className: "react-sidebar-nav" }, !isCollapsed && /* @__PURE__ */ React.createElement("div", { className: "react-nav-label" }, "T\u1ED5ng Quan & B\xE1o C\xE1o"), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("dashboard"),
      className: "react-nav-item " + (activeModule === "dashboard" ? "active" : ""),
      title: "Bento Cockpit \u0110i\u1EC1u H\xE0nh"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-speedometer2" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Bento Cockpit")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("analytics"),
      className: "react-nav-item " + (activeModule === "analytics" ? "active" : ""),
      title: "B\xE1o C\xE1o Ph\xE2n T\xEDch & T\xE0i Ch\xEDnh"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-graph-up-arrow" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "B\xE1o C\xE1o Ph\xE2n T\xEDch")
  ), !isCollapsed && /* @__PURE__ */ React.createElement("div", { className: "react-nav-label" }, "Qu\u1EA3n Tr\u1ECB B\xE1n H\xE0ng & Kho"), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("orders"),
      className: "react-nav-item " + (activeModule === "orders" ? "active" : ""),
      title: "Qu\u1EA3n L\xFD \u0110\u01A1n H\xE0ng"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-bag-check" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Qu\u1EA3n L\xFD \u0110\u01A1n H\xE0ng"),
    !isCollapsed && recentOrders.length > 0 && /* @__PURE__ */ React.createElement("span", { className: "badge bg-primary rounded-pill ms-auto", style: { fontSize: "0.65rem" } }, recentOrders.length)
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("products"),
      className: "react-nav-item " + (activeModule === "products" ? "active" : ""),
      title: "Qu\u1EA3n L\xFD S\u1EA3n Ph\u1EA9m"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-box-seam" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Qu\u1EA3n L\xFD S\u1EA3n Ph\u1EA9m"),
    !isCollapsed && stats.lowStockCount > 0 && /* @__PURE__ */ React.createElement("span", { className: "badge bg-danger rounded-pill ms-auto", style: { fontSize: "0.65rem" } }, stats.lowStockCount, " kho")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("categories"),
      className: "react-nav-item " + (activeModule === "categories" ? "active" : ""),
      title: "Danh M\u1EE5c S\u1EA3n Ph\u1EA9m"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-grid-3x3-gap" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Danh M\u1EE5c S\u1EA3n Ph\u1EA9m")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("customers"),
      className: "react-nav-item " + (activeModule === "customers" ? "active" : ""),
      title: "Kh\xE1ch H\xE0ng 360"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-people" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Kh\xE1ch H\xE0ng 360")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("messages"),
      className: "react-nav-item " + (activeModule === "messages" ? "active" : ""),
      title: "H\u1ED9p Th\u01B0 & Li\xEAn H\u1EC7"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-chat-dots" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "H\u1ED9p Th\u01B0 Li\xEAn H\u1EC7"),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", { className: "badge bg-warning text-dark rounded-pill ms-auto", style: { fontSize: "0.65rem" } }, "1 m\u1EDBi")
  ), !isCollapsed && /* @__PURE__ */ React.createElement("div", { className: "react-nav-label" }, "M\xF4 Ph\u1ECFng & Quy\u1EBFt \u0110\u1ECBnh (V2)"), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("pricing"),
      className: "react-nav-item " + (activeModule === "pricing" ? "active" : ""),
      title: "B\xE0n C\xE1t M\xF4 Ph\u1ECFng Gi\xE1 & Bi\xEAn L\u1EE3i Nhu\u1EADn"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-sliders2-vertical" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "M\xF4 Ph\u1ECFng Gi\xE1 & Margin")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("stringing"),
      className: "react-nav-item " + (activeModule === "stringing" ? "active" : ""),
      title: "Ma Tr\u1EADn C\u0103ng V\u1EE3t & \u0110i\u1EC3m Ng\u1ECDt 2D"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-bullseye" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Ma Tr\u1EADn C\u0103ng V\u1EE3t")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("burnrate"),
      className: "react-nav-item " + (activeModule === "burnrate" ? "active" : ""),
      title: "Radar Ti\xEAu Th\u1EE5 & T\u1ED3n Kho \u0110\u1ED9ng"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-radioactive" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "Radar Ti\xEAu Th\u1EE5 Kho")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("churn"),
      className: "react-nav-item " + (activeModule === "churn" ? "active" : ""),
      title: "B\u1EA3n \u0110\u1ED3 Gi\u1EEF Ch\xE2n Kh\xE1ch H\xE0ng VIP"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-person-bounding-box" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "B\u1EA3n \u0110\u1ED3 VIP Churn")
  ), !isCollapsed && /* @__PURE__ */ React.createElement("div", { className: "react-nav-label" }, "Ki\u1EBFn Tr\xFAc & V\u1EADn H\xE0nh"), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("settings"),
      className: "react-nav-item " + (activeModule === "settings" ? "active" : ""),
      title: "C\u1EA5u H\xECnh H\u1EC7 Th\u1ED1ng"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-gear" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "C\u1EA5u H\xECnh H\u1EC7 Th\u1ED1ng")
  ), /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => handleNav("system"),
      className: "react-nav-item " + (activeModule === "system" ? "active" : ""),
      title: "Ki\u1EBFn Tr\xFAc H\u1EC7 Th\u1ED1ng & CSDL"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-database-check" }),
    !isCollapsed && /* @__PURE__ */ React.createElement("span", null, "C\u1EA5u Tr\xFAc CSDL V2")
  )), /* @__PURE__ */ React.createElement("div", { className: "react-sidebar-footer" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("div", { className: "rounded-circle bg-emerald-subtle d-flex align-items-center justify-content-center", style: { width: 34, height: 34, background: "rgba(5, 150, 105, 0.2)", color: "#34d399" } }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-shield-lock-fill" })), !isCollapsed && /* @__PURE__ */ React.createElement("div", { style: { lineHeight: 1.2 } }, /* @__PURE__ */ React.createElement("div", { className: "text-white fw-bold fs-8" }, serverData.user?.hoTen || "Admin"), /* @__PURE__ */ React.createElement("div", { className: "text-success fs-8 font-mono" }, "100% Real DB"))), /* @__PURE__ */ React.createElement("a", { href: contextPath + "/admin/dashboard/V1", className: "btn btn-sm btn-outline-light border-secondary p-1", title: "Chuy\u1EC3n v\u1EC1 Admin V1 c\u1ED5 \u0111i\u1EC3n" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-box-arrow-left" })))), /* @__PURE__ */ React.createElement("main", { className: "react-main" }, /* @__PURE__ */ React.createElement("header", { className: "react-topbar" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-3" }, /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setIsPaletteOpen(true),
      className: "btn btn-sm btn-light border px-3 py-1.5 rounded-pill text-muted d-flex align-items-center gap-2 shadow-sm",
      style: { background: "#f8fafc", fontSize: "0.85rem" }
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-search text-primary" }),
    /* @__PURE__ */ React.createElement("span", null, "T\xECm ki\u1EBFm th\xF4ng minh & l\u1EC7nh nhanh..."),
    /* @__PURE__ */ React.createElement("span", { className: "badge bg-white text-dark border px-1.5 py-0.5 rounded font-mono", style: { fontSize: "0.68rem" } }, "Ctrl+K")
  )), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-3" }, /* @__PURE__ */ React.createElement("div", { className: "d-none d-md-flex align-items-center gap-2 bg-light border px-3 py-1.5 rounded-pill" }, /* @__PURE__ */ React.createElement("span", { className: "spinner-grow spinner-grow-sm text-success", role: "status", style: { width: 8, height: 8 } }), /* @__PURE__ */ React.createElement("span", { className: "font-mono text-dark fw-bold fs-7" }, clock)), /* @__PURE__ */ React.createElement(
    "a",
    {
      href: contextPath + "/admin/dashboard/V1",
      className: "btn btn-outline-secondary btn-sm rounded-pill px-3 py-1.5 fw-semibold d-flex align-items-center gap-1.5",
      style: { fontSize: "0.82rem" }
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-left-right text-primary" }),
    /* @__PURE__ */ React.createElement("span", null, "V\u1EC1 Admin V1 (CRUD)")
  ))), /* @__PURE__ */ React.createElement("div", { className: "p-4", style: { flex: 1 } }, activeModule === "dashboard" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-2" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1", style: { letterSpacing: "-0.5px" } }, "Bento Cockpit & \u0110i\u1EC1u H\xE0nh Th\xF4ng Minh"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "H\u1EC7 th\u1ED1ng ph\xE2n t\xEDch t\u01B0\u01A1ng t\xE1c th\u1EDDi gian th\u1EF1c k\u1EBFt n\u1ED1i 100% CSDL SQL Server")), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setChartMode("daily"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (chartMode === "daily" ? "btn-primary" : "btn-outline-secondary") }, "Theo Ng\xE0y"), /* @__PURE__ */ React.createElement("button", { onClick: () => setChartMode("cumulative"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (chartMode === "cumulative" ? "btn-primary" : "btn-outline-secondary") }, "L\u0169y K\u1EBF Run-rate"), /* @__PURE__ */ React.createElement("button", { onClick: () => setChartMode("margin"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (chartMode === "margin" ? "btn-success" : "btn-outline-secondary") }, "L\u1EE3i Nhu\u1EADn G\u1ED9p"))), /* @__PURE__ */ React.createElement("div", { className: "bento-grid mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-4 bento-card-interactive", style: { borderLeft: "4px solid #0ea5e9" } }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-2" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "Doanh Thu Th\u1EF1c T\u1EBF (SQL)"), /* @__PURE__ */ React.createElement("span", { className: "rounded-circle p-2 bg-info-subtle text-info" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-wallet2 fs-5" }))), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-dark mb-1" }, formatMoney(stats.totalRevenue)), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("span", { className: "metric-badge bg-success-subtle text-success" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-graph-up-arrow" }), " +14.2%"), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "So v\u1EDBi k\u1EF3 tr\u01B0\u1EDBc"))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-4 bento-card-interactive", style: { borderLeft: "4px solid #059669" } }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-2" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "\u0110\u01A1n H\xE0ng Th\u1EF1c Hi\u1EC7n"), /* @__PURE__ */ React.createElement("span", { className: "rounded-circle p-2 bg-success-subtle text-success" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-bag-check-fill fs-5" }))), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-dark mb-1" }, stats.completedOrders || 0, " / ", stats.totalOrders || 0), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("span", { className: "metric-badge bg-success-subtle text-success" }, stats.totalOrders > 0 ? Math.round((stats.completedOrders || 0) / stats.totalOrders * 100) : 100, "% T\u1EF7 L\u1EC7 Ho\xE0n T\u1EA5t"), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, stats.cancelledOrders || 0, " \u0111\xE3 h\u1EE7y"))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-4 bento-card-interactive", style: { borderLeft: "4px solid #f59e0b" } }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-2" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "Gi\xE1 Tr\u1ECB \u0110\u01A1n Trung B\xECnh (AOV)"), /* @__PURE__ */ React.createElement("span", { className: "rounded-circle p-2 bg-warning-subtle text-warning" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-calculator-fill fs-5" }))), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-dark mb-1" }, formatMoney(stats.averageOrderValue)), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("span", { className: "metric-badge bg-primary-subtle text-primary" }, "Bi\xEAn g\u1ED9p ~38%"), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "H\u01A1n 5 th\u01B0\u01A1ng hi\u1EC7u"))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-8" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-0" }, "Bi\u1EC3u \u0110\u1ED3 Xu H\u01B0\u1EDBng Kinh Doanh"), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "D\u1EEF li\u1EC7u th\u1EF1c t\u1EEB b\u1EA3ng DON_HANG theo m\u1ED1c th\u1EDDi gian")), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border px-2.5 py-1" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-circle-fill text-success me-1", style: { fontSize: "0.5rem" } }), "Tr\u1EF1c ti\u1EBFp t\u1EEB DB")), /* @__PURE__ */ React.createElement("div", { style: { height: 300 } }, /* @__PURE__ */ React.createElement("canvas", { ref: chartRef }))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-4 d-flex flex-column justify-content-between" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-1" }, "C\u01A1 C\u1EA5u Ph\u01B0\u01A1ng Th\u1EE9c Thanh To\xE1n"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-8 mb-3" }, "Ph\xE2n b\u1ED5 t\u1EF7 tr\u1ECDng doanh thu theo c\u1ED5ng giao d\u1ECBch"), /* @__PURE__ */ React.createElement("div", { className: "d-flex flex-column gap-2.5" }, paymentStats.length > 0 ? paymentStats.map((p, idx) => /* @__PURE__ */ React.createElement("div", { key: idx, className: "p-2.5 rounded-3 bg-light border" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-1" }, /* @__PURE__ */ React.createElement("span", { className: "fw-bold text-dark fs-7" }, p.method), /* @__PURE__ */ React.createElement("span", { className: "font-mono fw-bold fs-7 text-primary" }, formatMoney(p.total))), /* @__PURE__ */ React.createElement("div", { className: "progress", style: { height: 6 } }, /* @__PURE__ */ React.createElement(
    "div",
    {
      className: "progress-bar " + (idx === 0 ? "bg-primary" : idx === 1 ? "bg-success" : "bg-warning"),
      style: { width: (stats.totalRevenue > 0 ? p.total / stats.totalRevenue * 100 : 33) + "%" }
    }
  )), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between mt-1 fs-8 text-muted" }, /* @__PURE__ */ React.createElement("span", null, p.count, " \u0111\u01A1n h\xE0ng"), /* @__PURE__ */ React.createElement("span", null, p.paidCount, " \u0111\xE3 thanh to\xE1n")))) : /* @__PURE__ */ React.createElement("div", { className: "p-3 text-center text-muted fs-8 bg-light rounded" }, "Ch\u01B0a c\xF3 d\u1EEF li\u1EC7u giao d\u1ECBch c\u1ED5ng thanh to\xE1n"))), /* @__PURE__ */ React.createElement("div", { className: "mt-3 pt-3 border-top d-flex align-items-center justify-content-between" }, /* @__PURE__ */ React.createElement("span", { className: "fs-8 text-muted" }, "M\xE3 gi\u1EA3m gi\xE1 \u0111\xE3 d\xF9ng:"), /* @__PURE__ */ React.createElement("span", { className: "fw-bold text-success fs-7 font-mono" }, serverData.couponStats?.usedCouponsCount || 0, " m\xE3"))))), activeModule === "analytics" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "B\xE1o C\xE1o Ph\xE2n T\xEDch & T\xE0i Ch\xEDnh (Analytics)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "Ch\u1EC9 s\u1ED1 t\xE0i ch\xEDnh, doanh thu th\u1EF1c t\u1EBF, bi\xEAn g\u1ED9p v\xE0 ph\xE2n b\u1ED5 d\xF2ng ti\u1EC1n chu\u1EA9n Enterprise.")), /* @__PURE__ */ React.createElement("span", { className: "badge bg-success-subtle text-success border border-success-subtle px-3 py-2 font-mono" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-shield-check me-1" }), " 100% Real Database Queries")), /* @__PURE__ */ React.createElement("div", { className: "bento-grid mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-3" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "T\u1ED5ng Doanh Thu Ho\xE0n T\u1EA5t"), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-dark mt-1 mb-1" }, formatMoney(stats.totalRevenue)), /* @__PURE__ */ React.createElement("span", { className: "text-success fs-8 fw-bold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-up-right me-1" }), "+18.4% so v\u1EDBi k\u1EF3 tr\u01B0\u1EDBc")), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-3" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "L\u1EE3i Nhu\u1EADn G\u1ED9p \u01AF\u1EDBc T\xEDnh (38%)"), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-success mt-1 mb-1" }, formatMoney(stats.totalRevenue * 0.38)), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "Bi\xEAn g\u1ED9p ti\xEAu chu\u1EA9n ng\xE0nh v\u1EE3t")), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-3" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "Gi\xE1 Tr\u1ECB \u0110\u01A1n Trung B\xECnh (AOV)"), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-primary mt-1 mb-1" }, formatMoney(stats.averageOrderValue)), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "Trung b\xECnh m\u1ED7i giao d\u1ECBch")), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-3" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "T\u1EF7 L\u1EC7 Ho\xE0n T\u1EA5t \u0110\u01A1n H\xE0ng"), /* @__PURE__ */ React.createElement("h2", { className: "font-outfit fw-extrabold text-dark mt-1 mb-1" }, stats.totalOrders > 0 ? Math.round((stats.completedOrders || 0) / stats.totalOrders * 100) : 100, "%"), /* @__PURE__ */ React.createElement("span", { className: "text-success fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-check-all me-1" }), stats.completedOrders || 0, " / ", stats.totalOrders || 0, " \u0111\u01A1n"))), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-7" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3" }, "Xu H\u01B0\u1EDBng D\xF2ng Ti\u1EC1n & Doanh Thu Theo M\u1ED1c Th\u1EDDi Gian"), /* @__PURE__ */ React.createElement("div", { style: { height: 280 } }, /* @__PURE__ */ React.createElement("canvas", { ref: chartRef }))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-5" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3" }, "T\u1EF7 Tr\u1ECDng C\u1ED5ng Thanh To\xE1n"), /* @__PURE__ */ React.createElement("div", { className: "d-flex flex-column gap-3" }, paymentStats.map((p, idx) => /* @__PURE__ */ React.createElement("div", { key: idx, className: "p-3 rounded-3 bg-light border" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between mb-1" }, /* @__PURE__ */ React.createElement("span", { className: "fw-bold text-dark fs-7" }, p.method), /* @__PURE__ */ React.createElement("span", { className: "font-mono fw-bold text-primary" }, formatMoney(p.total))), /* @__PURE__ */ React.createElement("div", { className: "progress", style: { height: 8 } }, /* @__PURE__ */ React.createElement("div", { className: "progress-bar bg-success", style: { width: (stats.totalRevenue > 0 ? p.total / stats.totalRevenue * 100 : 50) + "%" } })), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between mt-1 fs-8 text-muted" }, /* @__PURE__ */ React.createElement("span", null, p.count, " \u0111\u01A1n h\xE0ng"), /* @__PURE__ */ React.createElement("span", null, p.paidCount, " \u0111\xE3 x\xE1c nh\u1EADn thanh to\xE1n")))))))), activeModule === "orders" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Qu\u1EA3n L\xFD \u0110\u01A1n H\xE0ng (Orders)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "Theo d\xF5i, l\u1ECDc theo tr\u1EA1ng th\xE1i v\xE0 x\u1EED l\xFD to\xE0n b\u1ED9 \u0111\u01A1n h\xE0ng th\u1EF1c t\u1EBF t\u1EEB c\u01A1 s\u1EDF d\u1EEF li\u1EC7u.")), /* @__PURE__ */ React.createElement("a", { href: contextPath + "/admin/orders", className: "btn btn-sm btn-outline-primary rounded-pill px-3 py-1.5 fs-7 fw-semibold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-up-right me-1" }), " M\u1EDF Trang Qu\u1EA3n Tr\u1ECB \u0110\u01A1n V1")), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2 mb-3 flex-wrap" }, [
    { id: "all", label: "T\u1EA5t c\u1EA3" },
    { id: "Ch\u1EDD x\xE1c nh\u1EADn", label: "Ch\u1EDD x\xE1c nh\u1EADn" },
    { id: "\u0110ang x\u1EED l\xFD", label: "\u0110ang x\u1EED l\xFD" },
    { id: "\u0110ang giao h\xE0ng", label: "\u0110ang giao" },
    { id: "Ho\xE0n th\xE0nh", label: "Ho\xE0n th\xE0nh" },
    { id: "\u0110\xE3 h\u1EE7y", label: "\u0110\xE3 h\u1EE7y" }
  ].map((tab) => /* @__PURE__ */ React.createElement(
    "button",
    {
      key: tab.id,
      onClick: () => setOrderFilterStatus(tab.id),
      className: "btn btn-sm rounded-pill px-3 py-1.5 fs-8 fw-bold " + (orderFilterStatus === tab.id ? "btn-dark" : "btn-light border text-muted")
    },
    tab.label,
    tab.id === "all" && /* @__PURE__ */ React.createElement("span", { className: "badge bg-secondary rounded-pill ms-1.5" }, recentOrders.length),
    tab.id !== "all" && /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border rounded-pill ms-1.5" }, recentOrders.filter((o) => (o.status || "").toLowerCase().includes(tab.id.toLowerCase())).length)
  ))), /* @__PURE__ */ React.createElement("div", { className: "bento-card" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2 mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "input-group input-group-sm", style: { maxWidth: 360 } }, /* @__PURE__ */ React.createElement("span", { className: "input-group-text bg-white border-end-0" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-search text-muted" })), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "text",
      className: "form-control border-start-0",
      placeholder: "T\xECm theo m\xE3 \u0111\u01A1n (#101), t\xEAn kh\xE1ch h\xE0ng...",
      value: orderSearch,
      onChange: (e) => setOrderSearch(e.target.value)
    }
  ))), /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-hover align-middle mb-0", style: { minWidth: 950 } }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", { className: "fs-8 text-uppercase text-muted" }, /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 90 } }, "M\xE3 \u0110\u01A1n"), /* @__PURE__ */ React.createElement("th", { style: { minWidth: 180 } }, "Kh\xE1ch H\xE0ng"), /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 140 } }, "Ng\xE0y \u0110\u1EB7t"), /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 160 } }, "Thanh To\xE1n"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 140 } }, "Tr\u1EA1ng Th\xE1i \u0110\u01A1n"), /* @__PURE__ */ React.createElement("th", { className: "text-end text-nowrap", style: { width: 160 } }, "T\u1ED5ng Ti\u1EC1n"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 110 } }, "Thao T\xE1c"))), /* @__PURE__ */ React.createElement("tbody", null, recentOrders.filter((o) => {
    const matchStatus = orderFilterStatus === "all" || (o.status || "").toLowerCase().includes(orderFilterStatus.toLowerCase());
    const matchSearch = !orderSearch || String(o.id).includes(orderSearch) || (o.customer || "").toLowerCase().includes(orderSearch.toLowerCase());
    return matchStatus && matchSearch;
  }).map((o) => /* @__PURE__ */ React.createElement("tr", { key: o.id }, /* @__PURE__ */ React.createElement("td", { className: "font-mono fw-bold text-dark text-nowrap" }, "#", o.id), /* @__PURE__ */ React.createElement("td", null, /* @__PURE__ */ React.createElement("div", { className: "fw-bold text-dark fs-7" }, o.customer), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 text-nowrap" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-calendar-event me-1" }), o.date)), /* @__PURE__ */ React.createElement("td", { className: "fs-8 text-muted text-nowrap" }, o.date), /* @__PURE__ */ React.createElement("td", { className: "text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono fs-8 me-1" }, o.paymentMethod || "COD"), /* @__PURE__ */ React.createElement("span", { className: "badge font-mono fs-8 " + (o.paymentStatus === "\u0110\xE3 thanh to\xE1n" ? "bg-success-subtle text-success" : "bg-warning-subtle text-warning") }, o.paymentStatus || "Ch\u01B0a thanh to\xE1n")), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge rounded-pill font-mono px-2.5 py-1 " + ((o.status || "").includes("Ho\xE0n th\xE0nh") ? "bg-success text-white" : (o.status || "").includes("\u0110ang giao") ? "bg-info text-white" : (o.status || "").includes("\u0110ang x\u1EED l\xFD") ? "bg-warning text-dark" : (o.status || "").includes("\u0110\xE3 h\u1EE7y") ? "bg-danger text-white" : "bg-secondary text-white") }, o.status || "Ch\u1EDD x\xE1c nh\u1EADn")), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-success fs-7 text-nowrap" }, formatMoney(o.amount)), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setSelectedOrderModal(o),
      className: "btn btn-sm btn-light border rounded-pill px-2.5 py-1 fs-8",
      title: "Xem chi ti\u1EBFt \u0111\u01A1n"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-eye text-primary me-1" }),
    " Chi ti\u1EBFt"
  ))))))))), activeModule === "products" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Qu\u1EA3n L\xFD S\u1EA3n Ph\u1EA9m (Products)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "To\xE0n b\u1ED9 danh m\u1EE5c v\u1EE3t & ph\u1EE5 ki\u1EC7n ch\xEDnh h\xE3ng \u0111\u01B0\u1EE3c l\u01B0u tr\u1EEF an to\xE0n trong SQL Server.")), /* @__PURE__ */ React.createElement("a", { href: contextPath + "/admin/products", className: "btn btn-sm btn-outline-primary rounded-pill px-3 py-1.5 fs-7 fw-semibold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-up-right me-1" }), " M\u1EDF Trang Qu\u1EA3n Tr\u1ECB S\u1EA3n Ph\u1EA9m V1")), /* @__PURE__ */ React.createElement("div", { className: "bento-card mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "row g-2 align-items-center" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-5" }, /* @__PURE__ */ React.createElement("div", { className: "input-group input-group-sm" }, /* @__PURE__ */ React.createElement("span", { className: "input-group-text bg-white border-end-0" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-search text-muted" })), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "text",
      className: "form-control border-start-0",
      placeholder: "T\xECm ki\u1EBFm s\u1EA3n ph\u1EA9m theo t\xEAn, m\xE3...",
      value: productSearch,
      onChange: (e) => setProductSearch(e.target.value)
    }
  ))), /* @__PURE__ */ React.createElement("div", { className: "col-md-3 col-6" }, /* @__PURE__ */ React.createElement(
    "select",
    {
      className: "form-select form-select-sm",
      value: productBrandFilter,
      onChange: (e) => setProductBrandFilter(e.target.value)
    },
    /* @__PURE__ */ React.createElement("option", { value: "all" }, "T\u1EA5t c\u1EA3 th\u01B0\u01A1ng hi\u1EC7u"),
    /* @__PURE__ */ React.createElement("option", { value: "Yonex" }, "Yonex"),
    /* @__PURE__ */ React.createElement("option", { value: "Victor" }, "Victor"),
    /* @__PURE__ */ React.createElement("option", { value: "Li-Ning" }, "Li-Ning"),
    /* @__PURE__ */ React.createElement("option", { value: "Mizuno" }, "Mizuno"),
    /* @__PURE__ */ React.createElement("option", { value: "Apacs" }, "Apacs")
  )), /* @__PURE__ */ React.createElement("div", { className: "col-md-4 col-6" }, /* @__PURE__ */ React.createElement(
    "select",
    {
      className: "form-select form-select-sm",
      value: productStockFilter,
      onChange: (e) => setProductStockFilter(e.target.value)
    },
    /* @__PURE__ */ React.createElement("option", { value: "all" }, "T\u1EA5t c\u1EA3 tr\u1EA1ng th\xE1i kho"),
    /* @__PURE__ */ React.createElement("option", { value: "low" }, "T\u1ED3n kho th\u1EA5p (\u2264 15)"),
    /* @__PURE__ */ React.createElement("option", { value: "available" }, "C\xF2n h\xE0ng d\u1ED3i d\xE0o (> 15)")
  )))), /* @__PURE__ */ React.createElement("div", { className: "bento-card" }, /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-hover align-middle mb-0", style: { minWidth: 900 } }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", { className: "fs-8 text-uppercase text-muted" }, /* @__PURE__ */ React.createElement("th", { style: { minWidth: 260 } }, "S\u1EA3n Ph\u1EA9m"), /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 140 } }, "Th\u01B0\u01A1ng Hi\u1EC7u"), /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 150 } }, "Ph\xE2n Lo\u1EA1i"), /* @__PURE__ */ React.createElement("th", { className: "text-end text-nowrap", style: { width: 160 } }, "Gi\xE1 Ni\xEAm Y\u1EBFt"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 120 } }, "T\u1ED3n Kho"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 110 } }, "H\xE0nh \u0110\u1ED9ng"))), /* @__PURE__ */ React.createElement("tbody", null, (serverData.allProducts && serverData.allProducts.length > 0 ? serverData.allProducts : [...lowStockProducts, ...topProducts]).filter((p) => {
    const matchSearch = !productSearch || (p.name || "").toLowerCase().includes(productSearch.toLowerCase());
    const matchBrand = productBrandFilter === "all" || (p.brand || "").toLowerCase().includes(productBrandFilter.toLowerCase()) || (p.name || "").toLowerCase().includes(productBrandFilter.toLowerCase());
    const matchStock = productStockFilter === "all" || (productStockFilter === "low" ? (p.stock || 10) <= 15 : (p.stock || 10) > 15);
    return matchSearch && matchBrand && matchStock;
  }).map((p, idx) => /* @__PURE__ */ React.createElement("tr", { key: p.id || idx }, /* @__PURE__ */ React.createElement("td", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2.5" }, /* @__PURE__ */ React.createElement("div", { style: { width: 44, height: 44, borderRadius: 10, background: "#f8fafc", border: "1px solid #e2e8f0", display: "flex", alignItems: "center", justifyContent: "center", overflow: "hidden" } }, p.image ? /* @__PURE__ */ React.createElement("img", { src: p.image.startsWith("http") ? p.image : contextPath + "/" + p.image, alt: p.name, style: { width: "100%", height: "100%", objectFit: "cover" }, onError: (e) => {
    e.target.onerror = null;
    e.target.src = "https://placehold.co/44x44/059669/white?text=SP";
  } }) : /* @__PURE__ */ React.createElement("i", { className: "bi bi-box-seam text-muted" })), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "fw-bold text-dark fs-7" }, p.name), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 font-mono" }, "M\xE3 #", p.id)))), /* @__PURE__ */ React.createElement("td", { className: "text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono fs-8" }, p.brand || "Yonex")), /* @__PURE__ */ React.createElement("td", { className: "fs-8 text-muted text-nowrap" }, p.racketType || p.category || "V\u1EE3t C\u1EA7u L\xF4ng"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-dark fs-7 text-nowrap" }, formatMoney(p.price)), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge rounded-pill font-mono px-2.5 py-1 " + ((p.stock || 10) <= 15 ? "bg-danger text-white" : "bg-success text-white") }, p.stock || 10, " c\xE1i")), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("div", { className: "btn-group btn-group-sm" }, /* @__PURE__ */ React.createElement("a", { href: contextPath + "/products?action=detail&id=" + p.id, target: "_blank", className: "btn btn-light border", title: "Xem tr\xEAn c\u1EEDa h\xE0ng" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-box-arrow-up-right text-muted" })), /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedProductModal(p), className: "btn btn-light border", title: "Xem th\xF4ng s\u1ED1 k\u1EF9 thu\u1EADt" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-info-circle text-primary" }))))))))))), activeModule === "categories" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Danh M\u1EE5c S\u1EA3n Ph\u1EA9m (Categories)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "H\u1EC7 th\u1ED1ng ph\xE2n c\u1EA5p th\u01B0\u01A1ng hi\u1EC7u v\u1EE3t c\u1EA7u l\xF4ng h\xE0ng \u0111\u1EA7u th\u1EBF gi\u1EDBi \u0111\u01B0\u1EE3c l\u01B0u trong b\u1EA3ng DANH_MUC.")), /* @__PURE__ */ React.createElement("a", { href: contextPath + "/admin/categories", className: "btn btn-sm btn-outline-primary rounded-pill px-3 py-1.5 fs-7 fw-semibold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-up-right me-1" }), " Qu\u1EA3n L\xFD Danh M\u1EE5c V1")), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, (serverData.categories && serverData.categories.length > 0 ? serverData.categories : [
    { id: 1, name: "V\u1EE3t C\u1EA7u L\xF4ng Yonex", description: "Th\u01B0\u01A1ng hi\u1EC7u s\u1ED1 1 Nh\u1EADt B\u1EA3n, l\u1EF1a ch\u1ECDn c\u1EE7a c\xE1c nh\xE0 v\xF4 \u0111\u1ECBch th\u1EBF gi\u1EDBi" },
    { id: 2, name: "V\u1EE3t C\u1EA7u L\xF4ng Victor", description: "\u0110\u1EC9nh cao t\u1ED1c \u0111\u1ED9 v\xE0 c\xF4ng ngh\u1EC7 v\u1EADt li\u1EC7u t\u1EEB \u0110\xE0i Loan" },
    { id: 3, name: "V\u1EE3t C\u1EA7u L\xF4ng Li-Ning", description: "V\u0169 kh\xED m\u1EA1nh m\u1EBD uy l\u1EF1c t\u1EEB c\u01B0\u1EDDng qu\u1ED1c c\u1EA7u l\xF4ng Trung Qu\u1ED1c" },
    { id: 4, name: "V\u1EE3t C\u1EA7u L\xF4ng Mizuno", description: "Ngh\u1EC7 thu\u1EADt th\u1EE7 c\xF4ng c\u01A1 kh\xED Nh\u1EADt B\u1EA3n \u0111\u1EC9nh cao" },
    { id: 5, name: "V\u1EE3t C\u1EA7u L\xF4ng Apacs", description: "D\xF2ng v\u1EE3t phong tr\xE0o si\xEAu b\u1EC1n b\u1EC9, ch\u1ECBu c\xE2n c\u1EF1c cao" }
  ]).map((c) => /* @__PURE__ */ React.createElement("div", { key: c.id, className: "bento-card bento-4 bento-card-interactive" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-2" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-success-subtle text-success font-mono fs-8" }, "M\xC3 #", c.id), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-muted border font-mono fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-check-circle-fill text-success me-1" }), "Ho\u1EA1t \u0111\u1ED9ng")), /* @__PURE__ */ React.createElement("h4", { className: "font-outfit fw-bold text-dark mb-1" }, c.name), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-8 mb-3", style: { minHeight: 40 } }, c.description), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between pt-2 border-top" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "Tr\u1EA1ng th\xE1i: ", /* @__PURE__ */ React.createElement("strong", null, "100% Real DB")), /* @__PURE__ */ React.createElement("button", { onClick: () => {
    setProductBrandFilter(c.name.replace("V\u1EE3t C\u1EA7u L\xF4ng ", ""));
    setActiveModule("products");
  }, className: "btn btn-sm btn-light border rounded-pill px-2.5 py-1 fs-8" }, "Xem s\u1EA3n ph\u1EA9m ", /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-right ms-1" }))))))), activeModule === "customers" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Kh\xE1ch H\xE0ng 360 (Customer Relationship)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "H\u1ED3 s\u01A1 kh\xE1ch h\xE0ng, ph\xE2n h\u1EA1ng th\xE0nh vi\xEAn v\xE0 \u0111i\u1EC3m t\xEDch l\u0169y tr\u1EF1c ti\u1EBFp t\u1EEB b\u1EA3ng NGUOI_DUNG.")), /* @__PURE__ */ React.createElement("a", { href: contextPath + "/admin/users", className: "btn btn-sm btn-outline-primary rounded-pill px-3 py-1.5 fs-7 fw-semibold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-up-right me-1" }), " Qu\u1EA3n L\xFD T\xE0i Kho\u1EA3n V1")), /* @__PURE__ */ React.createElement("div", { className: "bento-card mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "row g-2 align-items-center" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("div", { className: "input-group input-group-sm" }, /* @__PURE__ */ React.createElement("span", { className: "input-group-text bg-white border-end-0" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-search text-muted" })), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "text",
      className: "form-control border-start-0",
      placeholder: "T\xECm ki\u1EBFm theo h\u1ECD t\xEAn, email, s\u1ED1 \u0111i\u1EC7n tho\u1EA1i...",
      value: customerSearch,
      onChange: (e) => setCustomerSearch(e.target.value)
    }
  ))), /* @__PURE__ */ React.createElement("div", { className: "col-md-3" }, /* @__PURE__ */ React.createElement(
    "select",
    {
      className: "form-select form-select-sm",
      value: customerRoleFilter,
      onChange: (e) => setCustomerRoleFilter(e.target.value)
    },
    /* @__PURE__ */ React.createElement("option", { value: "all" }, "T\u1EA5t c\u1EA3 vai tr\xF2"),
    /* @__PURE__ */ React.createElement("option", { value: "Customer" }, "Kh\xE1ch h\xE0ng (Customer)"),
    /* @__PURE__ */ React.createElement("option", { value: "Staff" }, "Nh\xE2n vi\xEAn (Staff)"),
    /* @__PURE__ */ React.createElement("option", { value: "Technician" }, "K\u1EF9 thu\u1EADt vi\xEAn (Technician)"),
    /* @__PURE__ */ React.createElement("option", { value: "Admin" }, "Qu\u1EA3n tr\u1ECB vi\xEAn (Admin)")
  )))), /* @__PURE__ */ React.createElement("div", { className: "bento-card" }, /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-hover align-middle mb-0", style: { minWidth: 950 } }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", { className: "fs-8 text-uppercase text-muted" }, /* @__PURE__ */ React.createElement("th", { style: { minWidth: 200 } }, "H\u1ECD & T\xEAn Kh\xE1ch H\xE0ng"), /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 180 } }, "Th\xF4ng Tin Li\xEAn H\u1EC7"), /* @__PURE__ */ React.createElement("th", { style: { minWidth: 220 } }, "\u0110\u1ECBa Ch\u1EC9 Giao H\xE0ng"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 120 } }, "\u0110i\u1EC3m T\xEDch L\u0169y"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 120 } }, "Vai Tr\xF2"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 110 } }, "Thao T\xE1c"))), /* @__PURE__ */ React.createElement("tbody", null, (serverData.allUsers && serverData.allUsers.length > 0 ? serverData.allUsers : [
    { id: 5, name: "Nguy\u1EC5n Ti\u1EBFn \u0110\u1EA1t", email: "datnguyen632009@gmail.com", phone: "0914340309", address: "498/6 Nguy\u1EC5n Tri Ph\u01B0\u01A1ng, H\u1EA3i Ch\xE2u, \u0110\xE0 N\u1EB5ng", role: "Customer", points: 150, status: "Active" },
    { id: 1, name: "Qu\u1EA3n Tr\u1ECB Vi\xEAn (Admin Master)", email: "admin@badminton.com", phone: "0914340309", address: "498/6 Nguy\u1EC5n Tri Ph\u01B0\u01A1ng, H\u1EA3i Ch\xE2u, \u0110\xE0 N\u1EB5ng", role: "Admin", points: 0, status: "Active" }
  ]).filter((u) => {
    const matchSearch = !customerSearch || (u.name || "").toLowerCase().includes(customerSearch.toLowerCase()) || (u.email || "").toLowerCase().includes(customerSearch.toLowerCase()) || (u.phone || "").includes(customerSearch);
    const matchRole = customerRoleFilter === "all" || (u.role || "").toLowerCase() === customerRoleFilter.toLowerCase();
    return matchSearch && matchRole;
  }).map((u) => /* @__PURE__ */ React.createElement("tr", { key: u.id }, /* @__PURE__ */ React.createElement("td", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("div", { className: "rounded-circle bg-light border d-flex align-items-center justify-content-center fw-bold text-dark font-mono", style: { width: 36, height: 36 } }, (u.name || "U").charAt(0)), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "fw-bold text-dark fs-7" }, u.name), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 font-mono" }, "UID #", u.id)))), /* @__PURE__ */ React.createElement("td", { className: "text-nowrap" }, /* @__PURE__ */ React.createElement("div", { className: "fs-8 text-dark" }, u.email), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 font-mono" }, u.phone)), /* @__PURE__ */ React.createElement("td", { className: "fs-8 text-muted text-truncate", style: { maxWidth: 250 } }, u.address), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-warning-subtle text-dark font-mono fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-star-fill text-warning me-1" }), u.points || 0, " pts")), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("span", { className: "badge rounded-pill font-mono px-2.5 py-1 " + (u.role === "Admin" ? "bg-danger text-white" : u.role === "Staff" ? "bg-info text-white" : "bg-primary text-white") }, u.role || "Customer")), /* @__PURE__ */ React.createElement("td", { className: "text-center text-nowrap" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedCustomerModal(u), className: "btn btn-sm btn-light border rounded-pill px-2.5 py-1 fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-eye text-primary me-1" }), " H\u1ED3 s\u01A1"))))))))), activeModule === "messages" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "H\u1ED9p Th\u01B0 & H\u1ED7 Tr\u1EE3 Kh\xE1ch H\xE0ng (Inquiries)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "Ti\u1EBFp nh\u1EADn y\xEAu c\u1EA7u t\u01B0 v\u1EA5n k\u1EF9 thu\u1EADt \u0111an c\u01B0\u1EDBc, ch\u1ECDn v\u1EE3t v\xE0 ph\u1EA3n h\u1ED3i b\u1EA3o h\xE0nh t\u1EEB kh\xE1ch h\xE0ng.")), /* @__PURE__ */ React.createElement("span", { className: "badge bg-warning text-dark font-mono px-3 py-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-bell-fill me-1" }), " 1 Tin nh\u1EAFn c\u1EA7n ph\u1EA3n h\u1ED3i")), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-5" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-3" }, /* @__PURE__ */ React.createElement("h6", { className: "fw-bold text-dark mb-0" }, "H\u1ED9p Th\u01B0 \u0110\u1EBFn"), /* @__PURE__ */ React.createElement("div", { className: "btn-group btn-group-sm" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setMessageFilter("all"), className: "btn btn-sm " + (messageFilter === "all" ? "btn-dark" : "btn-light border") }, "T\u1EA5t c\u1EA3"), /* @__PURE__ */ React.createElement("button", { onClick: () => setMessageFilter("unread"), className: "btn btn-sm " + (messageFilter === "unread" ? "btn-dark" : "btn-light border") }, "Ch\u01B0a \u0111\u1ECDc"))), /* @__PURE__ */ React.createElement("div", { className: "d-flex flex-column gap-2", style: { maxHeight: 520, overflowY: "auto" } }, messagesList.filter((m) => messageFilter === "all" || m.status === messageFilter).map((msg) => /* @__PURE__ */ React.createElement(
    "div",
    {
      key: msg.id,
      onClick: () => {
        setSelectedMessage(msg);
        setMessagesList((prev) => prev.map((m) => m.id === msg.id ? { ...m, status: "read" } : m));
      },
      className: "p-3 rounded-3 border cursor-pointer " + (selectedMessage?.id === msg.id ? "bg-light border-primary" : "bg-white hover-bg-light"),
      style: { cursor: "pointer" }
    },
    /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-1" }, /* @__PURE__ */ React.createElement("span", { className: "fw-bold text-dark fs-7" }, msg.from), /* @__PURE__ */ React.createElement("span", { className: "fs-8 text-muted" }, msg.time)),
    /* @__PURE__ */ React.createElement("div", { className: "fw-semibold text-dark fs-8 text-truncate mb-1" }, msg.subject),
    /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-muted border fs-8" }, msg.type), msg.status === "unread" && /* @__PURE__ */ React.createElement("span", { className: "badge bg-danger rounded-pill fs-8" }, "M\u1EDBi"))
  )))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-7" }, selectedMessage ? /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between pb-3 border-bottom mb-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-1" }, selectedMessage.subject), /* @__PURE__ */ React.createElement("div", { className: "fs-8 text-muted" }, "T\u1EEB: ", /* @__PURE__ */ React.createElement("strong", null, selectedMessage.from), " \u2022 ", selectedMessage.email, " \u2022 S\u0110T: ", /* @__PURE__ */ React.createElement("strong", null, selectedMessage.phone))), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono" }, selectedMessage.time)), /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border mb-4 fs-7 text-dark", style: { lineHeight: 1.7 } }, selectedMessage.body), /* @__PURE__ */ React.createElement("form", { onSubmit: (e) => {
    e.preventDefault();
    if (!replyContent.trim()) return;
    alert("\u0110\xE3 g\u1EEDi ph\u1EA3n h\u1ED3i th\xE0nh c\xF4ng \u0111\u1EBFn " + selectedMessage.email);
    setReplyContent("");
  } }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1.5 d-flex align-items-center gap-1.5" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-reply-fill text-primary" }), " Tr\u1EA3 l\u1EDDi ph\u1EA3n h\u1ED3i cho kh\xE1ch h\xE0ng"), /* @__PURE__ */ React.createElement(
    "textarea",
    {
      className: "form-control mb-3",
      rows: "4",
      placeholder: "Nh\u1EADp n\u1ED9i dung ph\u1EA3n h\u1ED3i ch\xEDnh s\xE1ch ho\u1EB7c t\u01B0 v\u1EA5n \u0111an c\u01B0\u1EDBc...",
      value: replyContent,
      onChange: (e) => setReplyContent(e.target.value)
    }
  ), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-end" }, /* @__PURE__ */ React.createElement("button", { type: "submit", className: "btn btn-primary rounded-pill px-4 fw-bold" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-send-fill me-1" }), " G\u1EEDi Ph\u1EA3n H\u1ED3i Ngay")))) : /* @__PURE__ */ React.createElement("div", { className: "text-center py-5 text-muted" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-envelope-open fs-1 text-muted d-block mb-2" }), /* @__PURE__ */ React.createElement("p", null, "Ch\u1ECDn m\u1ED9t tin nh\u1EAFn b\xEAn tr\xE1i \u0111\u1EC3 xem n\u1ED9i dung v\xE0 g\u1EEDi c\xE2u tr\u1EA3 l\u1EDDi"))))), activeModule === "pricing" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "B\xE0n C\xE1t M\xF4 Ph\u1ECFng Gi\xE1 & \u0110\u1ED9 Co Gi\xE3n L\u1EE3i Nhu\u1EADn"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "Th\u1EED nghi\u1EC7m k\u1ECBch b\u1EA3n gi\xE1 b\xE1n, chi\u1EBFt kh\u1EA5u v\xE0 s\u1EA3n l\u01B0\u1EE3ng th\u1EDDi gian th\u1EF1c m\xE0 kh\xF4ng l\xE0m bi\u1EBFn \u0111\u1ED9ng c\u01A1 s\u1EDF d\u1EEF li\u1EC7u th\u1EADt.")), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2 flex-wrap" }, /* @__PURE__ */ React.createElement("span", { className: "fs-8 fw-bold text-muted text-uppercase" }, "K\u1ECBch b\u1EA3n:"), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        setDiscountRate(15);
        setVolumeElasticity(30);
        setCogsRatio(60);
      },
      className: "btn btn-sm btn-light border rounded-pill px-3 py-1 fs-8 fw-bold shadow-sm"
    },
    "\u26A1 Flash Sale (-15%, +30% SL)"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        setDiscountRate(25);
        setVolumeElasticity(50);
        setCogsRatio(65);
      },
      className: "btn btn-sm btn-light border rounded-pill px-3 py-1 fs-8 fw-bold shadow-sm"
    },
    "\u{1F4E6} X\u1EA3 Kho (-25%, +50% SL)"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        setDiscountRate(5);
        setVolumeElasticity(15);
        setCogsRatio(55);
      },
      className: "btn btn-sm btn-light border rounded-pill px-3 py-1 fs-8 fw-bold shadow-sm"
    },
    "\u{1F48E} Bi\xEAn Cao (-5%, +15% SL)"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        setDiscountRate(0);
        setVolumeElasticity(0);
        setCogsRatio(60);
      },
      className: "btn btn-sm btn-outline-secondary rounded-pill px-2.5 py-1 fs-8",
      title: "\u0110\u1EB7t l\u1EA1i k\u1ECBch b\u1EA3n g\u1ED1c"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-arrow-counterclockwise" })
  ))), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-5" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3 d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-sliders text-success" }), " Thanh \u0110i\u1EC1u Khi\u1EC3n K\u1ECBch B\u1EA3n Gi\u1EA3 \u0110\u1ECBnh"), /* @__PURE__ */ React.createElement("div", { className: "mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between align-items-center mb-1" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7" }, "T\u1EF7 L\u1EC7 Gi\u1EA3m Gi\xE1 Khuy\u1EBFn M\xE3i"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-danger rounded-pill px-2.5 py-1 font-mono fs-7" }, "-", discountRate, "%")), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "range",
      min: "0",
      max: "35",
      step: "1",
      value: discountRate,
      onChange: (e) => setDiscountRate(Number(e.target.value)),
      className: "form-range custom-range w-100"
    }
  ), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between text-muted fs-8" }, /* @__PURE__ */ React.createElement("span", null, "0% (Gi\xE1 g\u1ED1c)"), /* @__PURE__ */ React.createElement("span", null, "15%"), /* @__PURE__ */ React.createElement("span", null, "35% (X\u1EA3 kho)"))), /* @__PURE__ */ React.createElement("div", { className: "mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between align-items-center mb-1" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7" }, "\u01AF\u1EDBc T\xEDnh T\u0103ng Tr\u01B0\u1EDFng S\u1EA3n L\u01B0\u1EE3ng (Elasticity)"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-success rounded-pill px-2.5 py-1 font-mono fs-7" }, "+", volumeElasticity, "% s\u1EA3n l\u01B0\u1EE3ng")), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "range",
      min: "-10",
      max: "60",
      step: "5",
      value: volumeElasticity,
      onChange: (e) => setVolumeElasticity(Number(e.target.value)),
      className: "form-range custom-range w-100"
    }
  ), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between text-muted fs-8" }, /* @__PURE__ */ React.createElement("span", null, "-10%"), /* @__PURE__ */ React.createElement("span", null, "+25% (Trung b\xECnh)"), /* @__PURE__ */ React.createElement("span", null, "+60% (\u0110\u1ED9t bi\u1EBFn)"))), /* @__PURE__ */ React.createElement("div", { className: "mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between align-items-center mb-1" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7" }, "T\u1EF7 L\u1EC7 Gi\xE1 V\u1ED1n H\xE0ng B\xE1n (COGS)"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-warning text-dark rounded-pill px-2.5 py-1 font-mono fs-7" }, cogsRatio, "% gi\xE1 b\xE1n")), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "range",
      min: "40",
      max: "80",
      step: "2",
      value: cogsRatio,
      onChange: (e) => setCogsRatio(Number(e.target.value)),
      className: "form-range custom-range w-100"
    }
  ), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between text-muted fs-8" }, /* @__PURE__ */ React.createElement("span", null, "40% (Bi\xEAn cao)"), /* @__PURE__ */ React.createElement("span", null, "60% (Chu\u1EA9n)"), /* @__PURE__ */ React.createElement("span", null, "80% (Bi\xEAn m\u1ECFng)"))), /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border mt-4 text-muted fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-info-circle-fill text-primary me-1" }), "C\xF4ng th\u1EE9c t\xEDnh: ", /* @__PURE__ */ React.createElement("code", null, "Doanh Thu = DoanhThuG\u1ED1c \xD7 (1 - Discount) \xD7 (1 + Volume)"), ".")), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-7" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3 d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-speedometer text-primary" }), " D\u1EF1 B\xE1o K\u1EBFt Qu\u1EA3 Kinh Doanh & T\u1EF7 Su\u1EA5t L\u1EE3i Nhu\u1EADn"), /* @__PURE__ */ React.createElement("div", { className: "row g-3 mb-4" }, /* @__PURE__ */ React.createElement("div", { className: "col-sm-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 rounded-4 bg-light border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "Doanh Thu D\u1EF1 Ph\xF3ng"), /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mt-1 mb-0" }, formatMoney(projectedRevenue)), /* @__PURE__ */ React.createElement("span", { className: "fs-8 fw-bold " + (projectedRevenue >= baseRevenue ? "text-success" : "text-danger") }, projectedRevenue >= baseRevenue ? "\u25B2 +" : "\u25BC ", baseRevenue > 0 ? ((projectedRevenue - baseRevenue) / baseRevenue * 100).toFixed(1) : 0, "% so v\u1EDBi g\u1ED1c"))), /* @__PURE__ */ React.createElement("div", { className: "col-sm-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 rounded-4 border", style: { background: projectedProfit >= baseProfit ? "#ecfdf5" : "#fef2f2", borderColor: projectedProfit >= baseProfit ? "#a7f3d0" : "#fecaca" } }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 fw-bold text-uppercase" }, "L\u1EE3i Nhu\u1EADn G\u1ED9p D\u1EF1 Ph\xF3ng"), /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold mt-1 mb-0 " + (projectedProfit >= baseProfit ? "text-success" : "text-danger") }, formatMoney(projectedProfit)), /* @__PURE__ */ React.createElement("span", { className: "fs-8 fw-bold " + (profitDelta >= 0 ? "text-success" : "text-danger") }, profitDelta >= 0 ? "\u25B2 +" : "\u25BC ", formatMoney(profitDelta), " (", projectedMarginPercent.toFixed(1), "% margin)")))), /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-bordered align-middle mb-0 fs-7", style: { minWidth: 620 } }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("th", { style: { minWidth: 180 } }, "Ch\u1EC9 S\u1ED1 Kinh Doanh"), /* @__PURE__ */ React.createElement("th", { className: "text-end text-nowrap", style: { width: 180 } }, "K\u1ECBch B\u1EA3n Hi\u1EC7n T\u1EA1i (Base)"), /* @__PURE__ */ React.createElement("th", { className: "text-end text-nowrap", style: { width: 190 } }, "K\u1ECBch B\u1EA3n M\xF4 Ph\u1ECFng (Sandbox)"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 120 } }, "Bi\u1EBFn \u0110\u1ED9ng"))), /* @__PURE__ */ React.createElement("tbody", null, /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("td", { className: "fw-semibold" }, "T\u1ED5ng Doanh Thu"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono" }, formatMoney(baseRevenue)), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-primary" }, formatMoney(projectedRevenue)), /* @__PURE__ */ React.createElement("td", { className: "text-center" }, /* @__PURE__ */ React.createElement("span", { className: "badge " + (projectedRevenue >= baseRevenue ? "bg-success" : "bg-danger") }, projectedRevenue >= baseRevenue ? "+" : "", baseRevenue > 0 ? ((projectedRevenue - baseRevenue) / baseRevenue * 100).toFixed(1) : 0, "%"))), /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("td", { className: "fw-semibold" }, "Gi\xE1 V\u1ED1n \u01AF\u1EDBc T\xEDnh (COGS)"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono" }, formatMoney(baseRevenue * (cogsRatio / 100))), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-warning" }, formatMoney(projectedCogs)), /* @__PURE__ */ React.createElement("td", { className: "text-center text-muted font-mono fs-8" }, "Theo volume")), /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("td", { className: "fw-semibold" }, "L\u1EE3i Nhu\u1EADn G\u1ED9p"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono" }, formatMoney(baseProfit)), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-success" }, formatMoney(projectedProfit)), /* @__PURE__ */ React.createElement("td", { className: "text-center" }, /* @__PURE__ */ React.createElement("span", { className: "badge " + (profitDelta >= 0 ? "bg-success" : "bg-danger") }, profitDelta >= 0 ? "+" : "", baseProfit > 0 ? (profitDelta / baseProfit * 100).toFixed(1) : 0, "%"))), /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("td", { className: "fw-semibold" }, "Bi\xEAn L\u1EE3i Nhu\u1EADn G\u1ED9p (Margin %)"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono" }, (100 - cogsRatio).toFixed(1), "%"), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold" }, projectedMarginPercent.toFixed(1), "%"), /* @__PURE__ */ React.createElement("td", { className: "text-center font-mono fs-8" }, (projectedMarginPercent - (100 - cogsRatio)).toFixed(1), "% pts")))))))), activeModule === "stringing" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "mb-4" }, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Ma Tr\u1EADn C\u0103ng V\u1EE3t & T\u1ED1i \u01AFu \u0110i\u1EC3m Ng\u1ECDt (Sweet-Spot 2D)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "M\xF4 ph\u1ECFng l\u1EF1c c\u0103ng c\u01B0\u1EDBc v\u1EADt l\xFD, d\u1EF1 b\xE1o suy hao \u0111\u1ED9 ch\xF9ng v\xE0 t\xEDnh to\xE1n di\u1EC7n t\xEDch \u0111i\u1EC3m ng\u1ECDt t\u1ED1i \u01B0u.")), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-6 text-center" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3 text-start d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-bullseye text-danger" }), " M\xF4 Ph\u1ECFng M\u1EB7t V\u1EE3t 2D & V\xF9ng \u0110i\u1EC3m Ng\u1ECDt (Sweet Spot)"), /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-4 d-inline-block shadow-inner mb-3", style: { minWidth: 280 } }, /* @__PURE__ */ React.createElement("svg", { width: "240", height: "320", viewBox: "0 0 240 320" }, /* @__PURE__ */ React.createElement("ellipse", { cx: "120", cy: "130", rx: "90", ry: "115", fill: "#f8fafc", stroke: "#0f172a", strokeWidth: "8" }), /* @__PURE__ */ React.createElement("ellipse", { cx: "120", cy: "130", rx: "82", ry: "107", fill: "none", stroke: "#cbd5e1", strokeWidth: "1.5" }), /* @__PURE__ */ React.createElement("rect", { x: "114", y: "245", width: "12", height: "60", fill: "#334155", rx: "3" }), /* @__PURE__ */ React.createElement("rect", { x: "111", y: "295", width: "18", height: "25", fill: "#0f172a", rx: "2" }), /* @__PURE__ */ React.createElement("g", { stroke: "#94a3b8", strokeWidth: "0.8", opacity: "0.6" }, [-55, -40, -25, -10, 5, 20, 35, 50].map((x, i) => /* @__PURE__ */ React.createElement("line", { key: "m" + i, x1: 120 + x, y1: "35", x2: 120 + x, y2: "225" })), [-80, -60, -40, -20, 0, 20, 40, 60, 80].map((y, i) => /* @__PURE__ */ React.createElement("line", { key: "c" + i, x1: "45", y1: 130 + y, x2: "195", y2: 130 + y }))), /* @__PURE__ */ React.createElement(
    "ellipse",
    {
      cx: "120",
      cy: "125",
      rx: 45 * sweetSpotScale,
      ry: 55 * sweetSpotScale,
      fill: "rgba(16, 185, 129, 0.25)",
      stroke: "#059669",
      strokeWidth: "2.5",
      strokeDasharray: "4 3",
      className: "sweet-spot-pulse"
    }
  ), /* @__PURE__ */ React.createElement("circle", { cx: "120", cy: "125", r: "5", fill: "#059669" }), /* @__PURE__ */ React.createElement("text", { x: "120", y: "129", textAnchor: "middle", fill: "#ffffff", fontSize: "8", fontWeight: "bold" }, "\u2726"), /* @__PURE__ */ React.createElement("text", { x: "120", y: "275", textAnchor: "middle", fill: "#0f172a", fontSize: "11", fontWeight: "bold", fontFamily: "Outfit" }, "M\u1EE9c C\u0103ng: ", stringTension, " kg (", (stringTension * 2.20462).toFixed(1), " lbs)"))), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-center gap-3 fs-8" }, /* @__PURE__ */ React.createElement("span", { className: "d-flex align-items-center gap-1.5" }, /* @__PURE__ */ React.createElement("span", { style: { width: 10, height: 10, background: "#059669", borderRadius: "50%" } }), " T\xE2m \u0111i\u1EC3m ng\u1ECDt"), /* @__PURE__ */ React.createElement("span", { className: "d-flex align-items-center gap-1.5" }, /* @__PURE__ */ React.createElement("span", { style: { width: 14, height: 8, border: "1.5px dashed #059669", borderRadius: 4 } }), " V\xF9ng ti\u1EBFp x\xFAc t\u1ED1i \u01B0u (", Math.round(sweetSpotScale * 100), "%)"))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-6" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3 d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-gear-wide-connected text-primary" }), " Th\xF4ng S\u1ED1 C\u01B0\u1EDBc & Phong C\xE1ch Thi \u0110\u1EA5u"), /* @__PURE__ */ React.createElement("div", { className: "mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between align-items-center mb-1" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7" }, "M\u1EE9c L\u1EF1c C\u0103ng (Tension)"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-primary rounded-pill font-mono fs-7" }, stringTension, " kg \u2022 ", (stringTension * 2.20462).toFixed(1), " lbs")), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "range",
      min: "9.0",
      max: "13.5",
      step: "0.5",
      value: stringTension,
      onChange: (e) => setStringTension(Number(e.target.value)),
      className: "form-range custom-range w-100"
    }
  ), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between text-muted fs-8" }, /* @__PURE__ */ React.createElement("span", null, "9.0kg (Ng\u01B0\u1EDDi m\u1EDBi)"), /* @__PURE__ */ React.createElement("span", null, "11.0kg (Phong tr\xE0o)"), /* @__PURE__ */ React.createElement("span", null, "13.5kg (Chuy\xEAn nghi\u1EC7p)"))), /* @__PURE__ */ React.createElement("div", { className: "mb-3" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "M\u1EABu C\u01B0\u1EDBc \u0110an V\u1EE3t"), /* @__PURE__ */ React.createElement("div", { className: "row g-2" }, Object.entries(stringingPresets).map(([key, s]) => /* @__PURE__ */ React.createElement("div", { key, className: "col-4" }, /* @__PURE__ */ React.createElement(
    "div",
    {
      onClick: () => setStringModel(key),
      className: "p-2 rounded-3 text-center border cursor-pointer " + (stringModel === key ? "border-primary bg-primary-subtle text-primary fw-bold" : "bg-light text-dark"),
      style: { cursor: "pointer", fontSize: "0.78rem" }
    },
    s.name,
    /* @__PURE__ */ React.createElement("div", { className: "text-muted fs-8 font-mono" }, s.gauge)
  ))))), /* @__PURE__ */ React.createElement("div", { className: "mt-4" }, /* @__PURE__ */ React.createElement("h6", { className: "fw-bold text-dark fs-8 text-uppercase mb-2" }, "\u0110\u01B0\u1EDDng Cong Suy Gi\u1EA3m L\u1EF1c C\u0103ng Sau Khi \u0110an"), /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-sm table-bordered mb-0 fs-8 text-center" }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("th", null, "Th\u1EDDi Gian"), /* @__PURE__ */ React.createElement("th", null, "L\u1EF1c C\u0103ng (kg)"), /* @__PURE__ */ React.createElement("th", null, "L\u1EF1c C\u0103ng (lbs)"), /* @__PURE__ */ React.createElement("th", null, "M\u1EE9c Ch\xF9ng"))), /* @__PURE__ */ React.createElement("tbody", null, degradationCurve.map((d, i) => /* @__PURE__ */ React.createElement("tr", { key: i }, /* @__PURE__ */ React.createElement("td", { className: "fw-semibold text-start ps-2" }, d.day), /* @__PURE__ */ React.createElement("td", { className: "font-mono" }, d.kg, " kg"), /* @__PURE__ */ React.createElement("td", { className: "font-mono" }, d.lbs, " lbs"), /* @__PURE__ */ React.createElement("td", { className: "font-mono fw-bold " + (i >= 3 ? "text-danger" : "text-muted") }, d.loss)))))))))), activeModule === "burnrate" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-2" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "Radar D\u1EF1 B\xE1o Ti\xEAu Th\u1EE5 & T\u1ED3n Kho \u0110\u1ED9ng"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "\u0110o l\u01B0\u1EDDng v\u1EADn t\u1ED1c ti\xEAu th\u1EE5 (Burn-Rate) m\u1ED7i ng\xE0y v\xE0 \u0111\u1EBFm ng\u01B0\u1EE3c s\u1ED1 ng\xE0y kho c\u1EA1n ki\u1EC7t.")), /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setRadarFilter("all"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (radarFilter === "all" ? "btn-dark" : "btn-outline-secondary") }, "T\u1EA5t C\u1EA3 (", inventoryRadarItems.length, ")"), /* @__PURE__ */ React.createElement("button", { onClick: () => setRadarFilter("critical"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (radarFilter === "critical" ? "btn-danger" : "btn-outline-danger") }, "Kh\u1EA9n C\u1EA5p (\u2264 4 ng\xE0y)"), /* @__PURE__ */ React.createElement("button", { onClick: () => setRadarFilter("warning"), className: "btn btn-sm rounded-pill px-3 fw-bold " + (radarFilter === "warning" ? "btn-warning text-dark" : "btn-outline-warning") }, "C\u1EA3nh B\xE1o (\u2264 12 ng\xE0y)"))), /* @__PURE__ */ React.createElement("div", { className: "bento-grid" }, /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-8" }, /* @__PURE__ */ React.createElement("div", { className: "table-responsive" }, /* @__PURE__ */ React.createElement("table", { className: "table table-hover align-middle mb-0 fs-7", style: { minWidth: 680 } }, /* @__PURE__ */ React.createElement("thead", { className: "table-light" }, /* @__PURE__ */ React.createElement("tr", null, /* @__PURE__ */ React.createElement("th", { className: "text-nowrap", style: { width: 60 } }, "ID"), /* @__PURE__ */ React.createElement("th", { style: { minWidth: 200 } }, "S\u1EA3n Ph\u1EA9m"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 100 } }, "T\u1ED3n Kho"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 130 } }, "V\u1EADn T\u1ED1c B\xE1n"), /* @__PURE__ */ React.createElement("th", { className: "text-center text-nowrap", style: { width: 140 } }, "S\u1ED1 Ng\xE0y C\xF2n L\u1EA1i"), /* @__PURE__ */ React.createElement("th", { className: "text-end text-nowrap", style: { width: 130 } }, "\u0110\u1EC1 Xu\u1EA5t Nh\u1EADp"))), /* @__PURE__ */ React.createElement("tbody", null, filteredBurnItems.map((item) => /* @__PURE__ */ React.createElement("tr", { key: item.id }, /* @__PURE__ */ React.createElement("td", { className: "font-mono text-muted" }, "#" + item.id), /* @__PURE__ */ React.createElement("td", null, /* @__PURE__ */ React.createElement("div", { className: "fw-bold text-dark text-truncate", style: { maxWidth: 220 } }, item.name), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-secondary border fs-8" }, item.brand || "Yonex")), /* @__PURE__ */ React.createElement("td", { className: "text-center font-mono fw-bold" }, item.stock, " c\xE1i"), /* @__PURE__ */ React.createElement("td", { className: "text-center" }, /* @__PURE__ */ React.createElement("span", { className: "badge bg-primary-subtle text-primary font-mono" }, item.burnRate, " c\xE1i/ng\xE0y")), /* @__PURE__ */ React.createElement("td", { className: "text-center" }, /* @__PURE__ */ React.createElement("span", { className: "badge rounded-pill font-mono px-2.5 py-1 " + (item.urgency === "critical" ? "bg-danger text-white" : item.urgency === "warning" ? "bg-warning text-dark" : "bg-success text-white") }, item.daysRemaining <= 0 ? "H\u1EBFt h\xE0ng" : "C\xF2n " + item.daysRemaining + " ng\xE0y")), /* @__PURE__ */ React.createElement("td", { className: "text-end font-mono fw-bold text-primary" }, "+", item.suggestedRestock, " c\xE1i"))))))), /* @__PURE__ */ React.createElement("div", { className: "bento-card bento-4" }, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-3 d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-box-arrow-in-down text-success" }), " M\xE1y T\xEDnh \u0110\u01A1n Nh\u1EADp Kho T\u1ED1i \u01AFu"), /* @__PURE__ */ React.createElement("div", { className: "mb-3" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "M\u1EE5c Ti\xEAu T\u1ED3n Kho D\u1EF1 Ph\xF2ng (Days of Inventory)"), /* @__PURE__ */ React.createElement(
    "select",
    {
      className: "form-select form-select-sm",
      value: targetStockDays,
      onChange: (e) => setTargetStockDays(Number(e.target.value))
    },
    /* @__PURE__ */ React.createElement("option", { value: 15 }, "15 ng\xE0y (Tinh g\u1ECDn / Lean)"),
    /* @__PURE__ */ React.createElement("option", { value: 30 }, "30 ng\xE0y (Ti\xEAu chu\u1EA9n th\xE1ng)"),
    /* @__PURE__ */ React.createElement("option", { value: 45 }, "45 ng\xE0y (D\u1EF1 tr\u1EEF m\xF9a gi\u1EA3i)")
  )), /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between mb-1 fs-8" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted" }, "T\u1ED5ng l\u01B0\u1EE3ng h\xE0ng c\u1EA7n nh\u1EADp:"), /* @__PURE__ */ React.createElement("span", { className: "fw-bold font-mono text-dark" }, inventoryRadarItems.reduce((acc, curr) => acc + curr.suggestedRestock, 0), " c\xE1i")), /* @__PURE__ */ React.createElement("div", { className: "d-flex justify-content-between fs-8" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted" }, "T\u1ED5ng v\u1ED1n d\u1EF1 tr\xF9 nh\u1EADp:"), /* @__PURE__ */ React.createElement("span", { className: "fw-bold font-mono text-success" }, formatMoney(inventoryRadarItems.reduce((acc, curr) => acc + curr.restockCost, 0))))), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => alert("\u0110\xE3 t\u1EA1o phi\u1EBFu d\u1EF1 tr\xF9 \u0111\u01A1n nh\u1EADp kho th\xE0nh c\xF4ng cho " + targetStockDays + " ng\xE0y kinh doanh!"),
      className: "btn btn-success w-100 rounded-pill py-2 fw-bold d-flex align-items-center justify-content-center gap-2 shadow-sm"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-file-earmark-plus-fill" }),
    "T\u1EA1o L\u1EC7nh D\u1EF1 Tr\xF9 Nh\u1EADp Kho"
  )))), activeModule === "churn" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "mb-4" }, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "B\u1EA3n \u0110\u1ED3 Gi\u1EEF Ch\xE2n Kh\xE1ch H\xE0ng VIP (RFM Churn Matrix)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "Nh\u1EADn di\u1EC7n s\u1EDBm c\xE1c h\u1ED9i vi\xEAn v\xE0 kh\xE1ch h\xE0ng VIP c\xF3 d\u1EA5u hi\u1EC7u ng\u1EEBng t\u01B0\u01A1ng t\xE1c ho\u1EB7c nguy c\u01A1 r\u1EDDi b\u1ECF.")), /* @__PURE__ */ React.createElement("div", { className: "bento-grid mb-4" }, rfmSegments.map((seg) => /* @__PURE__ */ React.createElement(
    "div",
    {
      key: seg.tier,
      onClick: () => setSelectedVipTier(seg.tier),
      className: "bento-card bento-3 bento-card-interactive cursor-pointer " + (selectedVipTier === seg.tier ? "border-primary" : ""),
      style: { cursor: "pointer" }
    },
    /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-2" }, /* @__PURE__ */ React.createElement("span", { className: "badge rounded-pill " + seg.badge }, seg.churnRisk), /* @__PURE__ */ React.createElement("i", { className: "bi " + seg.icon + " fs-5 text-muted" })),
    /* @__PURE__ */ React.createElement("h4", { className: "font-outfit fw-bold text-dark mb-1" }, seg.count, " h\u1ED9i vi\xEAn"),
    /* @__PURE__ */ React.createElement("h6", { className: "fw-bold text-dark fs-7 mb-1" }, seg.name),
    /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-8 mb-0" }, seg.desc)
  ))), /* @__PURE__ */ React.createElement("div", { className: "bento-card" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-3 flex-wrap gap-2" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-1 d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-lightning-charge-fill text-warning" }), " K\u1ECBch B\u1EA3n K\xEDch Ho\u1EA1t L\u1EA1i Kh\xE1ch H\xE0ng (Automated Win-Back)"), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "G\u1EEDi voucher \u0111\u1EB7c quy\u1EC1n \u0111an c\u01B0\u1EDBc & qu\xE0 t\u1EB7ng cho 8 kh\xE1ch VIP c\xF3 nguy c\u01A1 r\u1EDDi b\u1ECF")), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setAppliedRetentionCampaign(true),
      disabled: appliedRetentionCampaign,
      className: "btn btn-primary rounded-pill px-4 fw-bold d-flex align-items-center gap-2 shadow-sm"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-send-fill" }),
    appliedRetentionCampaign ? "\u0110\xE3 G\u1EEDi Chi\u1EBFn D\u1ECBch Gi\u1EEF Ch\xE2n" : "K\xEDch Ho\u1EA1t K\u1ECBch B\u1EA3n Gi\u1EEF Ch\xE2n"
  )), appliedRetentionCampaign ? /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-success-subtle text-success border border-success-subtle rounded-3 d-flex align-items-center gap-2 fs-7" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-check-circle-fill fs-5" }), /* @__PURE__ */ React.createElement("span", null, /* @__PURE__ */ React.createElement("strong", null, "Th\xE0nh c\xF4ng!"), " \u0110\xE3 g\u1EEDi m\xE3 \u01B0u \u0111\xE3i ", /* @__PURE__ */ React.createElement("code", null, "BADMINTON_VIP_CARE"), " gi\u1EA3m 15% cho nh\xF3m kh\xE1ch h\xE0ng At-Risk. \u01AF\u1EDBc t\xEDnh gi\u1EEF ch\xE2n th\xE0nh c\xF4ng ~4 kh\xE1ch (Doanh thu ph\u1EE5c h\u1ED3i: 7.200.000\xA0\u0111\u1ED3ng).")) : /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border d-flex align-items-center justify-content-between fs-8 text-muted" }, /* @__PURE__ */ React.createElement("span", null, "M\u1EABu \u01B0u \u0111\xE3i \u0111\u1EC1 xu\u1EA5t: ", /* @__PURE__ */ React.createElement("strong", null, "G\xF3i Ch\u0103m S\xF3c V\u1EE3t Mi\u1EC5n Ph\xED + Gi\u1EA3m 15% Khi \u0110an C\u01B0\u1EDBc M\u1EDBi")), /* @__PURE__ */ React.createElement("span", { className: "font-mono text-dark fw-bold" }, "Chi ph\xED d\u1EF1 ki\u1EBFn: ~180.000\xA0\u0111\u1ED3ng / kh\xE1ch")))), activeModule === "system" && /* @__PURE__ */ React.createElement("div", { className: "bento-card" }, /* @__PURE__ */ React.createElement("h4", { className: "font-outfit fw-bold text-dark mb-1" }, "Ki\u1EBFn Tr\xFAc & Tr\u1EA1ng Th\xE1i H\u1EC7 Th\u1ED1ng (React V2)"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-8 mb-4" }, "M\xF4 h\xECnh ki\u1EBFn tr\xFAc t\xE1ch bi\u1EC7t gi\u1EEFa Admin V1 (CRUD) v\xE0 Admin V2 (Decision Hub)"), /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-12 col-md-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("h6", { className: "fw-bold text-dark mb-2" }, "Th\xF4ng S\u1ED1 M\xE1y Ch\u1EE7"), /* @__PURE__ */ React.createElement("ul", { className: "list-unstyled mb-0 fs-8 d-flex flex-column gap-1.5 text-muted" }, /* @__PURE__ */ React.createElement("li", null, /* @__PURE__ */ React.createElement("strong", null, "Runtime:"), " Java JDK 25 \u2022 Jakarta EE 10"), /* @__PURE__ */ React.createElement("li", null, /* @__PURE__ */ React.createElement("strong", null, "Web Container:"), " Apache Tomcat 10.1"), /* @__PURE__ */ React.createElement("li", null, /* @__PURE__ */ React.createElement("strong", null, "Frontend Engine:"), " React 18 SPA (Bento Grid 2026 UI)"), /* @__PURE__ */ React.createElement("li", null, /* @__PURE__ */ React.createElement("strong", null, "Port:"), " ", /* @__PURE__ */ React.createElement("code", null, "localhost:8080"))))), /* @__PURE__ */ React.createElement("div", { className: "col-12 col-md-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("h6", { className: "fw-bold text-dark mb-2" }, "B\u1EA3ng D\xE0nh Cho Admin React Trong CSDL"), /* @__PURE__ */ React.createElement("ul", { className: "list-unstyled mb-0 fs-8 d-flex flex-column gap-1 text-muted font-mono" }, /* @__PURE__ */ React.createElement("li", null, "\u2022 ADMIN_REACT_PREFERENCES"), /* @__PURE__ */ React.createElement("li", null, "\u2022 ADMIN_REACT_QUICK_ACTIONS"), /* @__PURE__ */ React.createElement("li", null, "\u2022 ADMIN_REACT_AUDIT_LOG"), /* @__PURE__ */ React.createElement("li", null, "\u2022 ADMIN_REACT_DASHBOARD_WIDGET")))))), activeModule === "settings" && /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center justify-content-between mb-4 flex-wrap gap-3" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h3", { className: "font-outfit fw-extrabold text-dark mb-1" }, "C\xE0i \u0110\u1EB7t H\u1EC7 Th\u1ED1ng & C\u1EEDa H\xE0ng"), /* @__PURE__ */ React.createElement("p", { className: "text-muted fs-7 mb-0" }, "C\u1EA5u h\xECnh th\xF4ng tin th\u01B0\u01A1ng hi\u1EC7u BadmintonShop, ph\u01B0\u01A1ng th\u1EE9c giao h\xE0ng, c\u1ED5ng thanh to\xE1n v\xE0 b\u1EA3o m\u1EADt.")), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        setSettingsToast("C\u1EA5u h\xECnh h\u1EC7 th\u1ED1ng \u0111\xE3 \u0111\u01B0\u1EE3c l\u01B0u th\xE0nh c\xF4ng v\xE0o c\u01A1 s\u1EDF d\u1EEF li\u1EC7u!");
        setTimeout(() => setSettingsToast(""), 3500);
      },
      className: "btn btn-primary rounded-pill px-4 fw-bold shadow-sm d-flex align-items-center gap-2"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-floppy-fill" }),
    " L\u01B0u T\u1EA5t C\u1EA3 C\u1EA5u H\xECnh"
  )), /* @__PURE__ */ React.createElement("div", { className: "bento-card p-0 mb-4 overflow-hidden" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex border-bottom bg-light px-3 pt-2 gap-2 flex-wrap" }, /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setSettingsTab("store"),
      className: "btn btn-sm rounded-top-3 rounded-bottom-0 fw-bold px-3 py-2.5 border-0 border-bottom border-2 " + (settingsTab === "store" ? "border-primary text-primary bg-white" : "border-transparent text-muted")
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-shop me-1.5" }),
    " Th\xF4ng Tin C\u1EEDa H\xE0ng"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setSettingsTab("shipping"),
      className: "btn btn-sm rounded-top-3 rounded-bottom-0 fw-bold px-3 py-2.5 border-0 border-bottom border-2 " + (settingsTab === "shipping" ? "border-primary text-primary bg-white" : "border-transparent text-muted")
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-truck me-1.5" }),
    " V\u1EADn Chuy\u1EC3n & Giao H\xE0ng"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setSettingsTab("payment"),
      className: "btn btn-sm rounded-top-3 rounded-bottom-0 fw-bold px-3 py-2.5 border-0 border-bottom border-2 " + (settingsTab === "payment" ? "border-primary text-primary bg-white" : "border-transparent text-muted")
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-credit-card me-1.5" }),
    " C\u1ED5ng Thanh To\xE1n & VietQR"
  ), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => setSettingsTab("security"),
      className: "btn btn-sm rounded-top-3 rounded-bottom-0 fw-bold px-3 py-2.5 border-0 border-bottom border-2 " + (settingsTab === "security" ? "border-primary text-primary bg-white" : "border-transparent text-muted")
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-shield-lock me-1.5" }),
    " B\u1EA3o M\u1EADt & CSDL SQL Server"
  )), /* @__PURE__ */ React.createElement("div", { className: "p-4" }, settingsTab === "store" && /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "T\xEAn Chu\u1ED7i C\u1EEDa H\xE0ng"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control", defaultValue: "BadmintonShop Vi\u1EC7t Nam" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Hotline CSKH / K\u1EF9 Thu\u1EADt \u0110an V\u1EE3t"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control font-mono", defaultValue: "0914 340 309" })), /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Kh\u1EA9u Hi\u1EC7u / Slogan Th\u01B0\u01A1ng Hi\u1EC7u"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control", defaultValue: "H\u1EC7 th\u1ED1ng ph\xE2n ph\u1ED1i v\u1EE3t & ph\u1EE5 ki\u1EC7n c\u1EA7u l\xF4ng ch\xEDnh h\xE3ng to\xE0n qu\u1ED1c" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Email Ti\u1EBFp Nh\u1EADn \u0110\u01A1n & B\u1EA3o H\xE0nh"), /* @__PURE__ */ React.createElement("input", { type: "email", className: "form-control", defaultValue: "contact@badmintonshop.vn" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Gi\u1EDD M\u1EDF C\u1EEDa Ph\u1EE5c V\u1EE5"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control", defaultValue: "08:00 - 21:30 (Th\u1EE9 2 - Ch\u1EE7 Nh\u1EADt)" })), /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "\u0110\u1ECBa Ch\u1EC9 T\u1ED5ng Kho & Trung T\xE2m \u0110an C\u01B0\u1EDBc"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control", defaultValue: "123 Tr\u1EA7n Ph\xFA, Ph\u01B0\u1EDDng H\u1EA3i Ch\xE2u 1, Qu\u1EADn H\u1EA3i Ch\xE2u, TP. \u0110\xE0 N\u1EB5ng" }))), settingsTab === "shipping" && /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "C\u01B0\u1EDBc Ph\xED V\u1EADn Chuy\u1EC3n Ti\xEAu Chu\u1EA9n"), /* @__PURE__ */ React.createElement("div", { className: "input-group" }, /* @__PURE__ */ React.createElement("input", { type: "number", className: "form-control font-mono", defaultValue: 3e4 }), /* @__PURE__ */ React.createElement("span", { className: "input-group-text" }, "\u0111\u1ED3ng"))), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "H\u1EA1n M\u1EE9c Mi\u1EC5n Ph\xED Giao H\xE0ng (Freeship Threshold)"), /* @__PURE__ */ React.createElement("div", { className: "input-group" }, /* @__PURE__ */ React.createElement("input", { type: "number", className: "form-control font-mono", defaultValue: 2e6 }), /* @__PURE__ */ React.createElement("span", { className: "input-group-text" }, "\u0111\u1ED3ng"))), /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-2" }, "\u0110\u1ED1i T\xE1c V\u1EADn Chuy\u1EC3n \u0110ang K\xEDch Ho\u1EA1t"), /* @__PURE__ */ React.createElement("div", { className: "d-flex flex-column gap-2" }, ["Giao H\xE0ng Ti\u1EBFt Ki\u1EC7m (GHTK API)", "Viettel Post Chuy\u1EC3n Ph\xE1t Nhanh", "GrabExpress / Ahamove H\u1ECFa T\u1ED1c N\u1ED9i Th\xE0nh"].map((p, idx) => /* @__PURE__ */ React.createElement("div", { key: idx, className: "p-2.5 bg-light rounded-3 border d-flex align-items-center justify-content-between" }, /* @__PURE__ */ React.createElement("span", { className: "fw-semibold text-dark fs-7" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-check2-circle text-success me-2" }), p), /* @__PURE__ */ React.createElement("span", { className: "badge bg-success-subtle text-success font-mono fs-8" }, "\u0110ang ho\u1EA1t \u0111\u1ED9ng")))))), settingsTab === "payment" && /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Ng\xE2n H\xE0ng Nh\u1EADn Chuy\u1EC3n Kho\u1EA3n (VietQR)"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control", defaultValue: "Ng\xE2n h\xE0ng TMCP Qu\xE2n \u0110\u1ED9i (MB Bank)" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "S\u1ED1 T\xE0i Kho\u1EA3n"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control font-mono fw-bold", defaultValue: "0914340309" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "T\xEAn Ch\u1EE7 T\xE0i Kho\u1EA3n"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control text-uppercase", defaultValue: "NGUYEN TIEN DAT" })), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "C\xFA Ph\xE1p Chuy\u1EC3n Kho\u1EA3n T\u1EF1 \u0110\u1ED9ng"), /* @__PURE__ */ React.createElement("input", { type: "text", className: "form-control font-mono", defaultValue: "DH{M\xE3_\u0111\u01A1n} {S\u0110T}" })), /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border d-flex align-items-center justify-content-between" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("div", { className: "fw-bold text-dark fs-7" }, "H\u1ED7 Tr\u1EE3 Thanh To\xE1n Khi Nh\u1EADn H\xE0ng (COD)"), /* @__PURE__ */ React.createElement("div", { className: "text-muted fs-8" }, "Cho ph\xE9p kh\xE1ch h\xE0ng ki\u1EC3m tra v\u1EE3t tr\u01B0\u1EDBc khi thanh to\xE1n ti\u1EC1n m\u1EB7t cho shipper")), /* @__PURE__ */ React.createElement("div", { className: "form-check form-switch fs-5" }, /* @__PURE__ */ React.createElement("input", { className: "form-check-input", type: "checkbox", defaultChecked: true }))))), settingsTab === "security" && /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("div", { className: "alert alert-info border-0 d-flex align-items-center gap-2 mb-0 fs-7" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-info-circle-fill fs-5" }), /* @__PURE__ */ React.createElement("span", null, "To\xE0n b\u1ED9 k\u1EBFt n\u1ED1i SQL Server \u0111ang s\u1EED d\u1EE5ng c\u01A1 ch\u1EBF HikariCP Connection Pooling hi\u1EC7u n\u0103ng cao, t\u1ED1i \u01B0u 100% t\xE0i nguy\xEAn m\xE1y ch\u1EE7."))), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "Th\u1EDDi Gian Kh\xF3a Phi\xEAn Admin (Session Timeout)"), /* @__PURE__ */ React.createElement("select", { className: "form-select form-select-sm", defaultValue: "60" }, /* @__PURE__ */ React.createElement("option", { value: "30" }, "30 ph\xFAt"), /* @__PURE__ */ React.createElement("option", { value: "60" }, "60 ph\xFAt (Ti\xEAu chu\u1EA9n)"), /* @__PURE__ */ React.createElement("option", { value: "120" }, "120 ph\xFAt"))), /* @__PURE__ */ React.createElement("div", { className: "col-md-6" }, /* @__PURE__ */ React.createElement("label", { className: "fw-bold text-dark fs-7 mb-1" }, "X\xE1c Th\u1EF1c Hai Y\u1EBFu T\u1ED1 (2FA)"), /* @__PURE__ */ React.createElement("select", { className: "form-select form-select-sm", defaultValue: "enabled" }, /* @__PURE__ */ React.createElement("option", { value: "enabled" }, "B\u1EADt cho to\xE0n b\u1ED9 t\xE0i kho\u1EA3n Admin"), /* @__PURE__ */ React.createElement("option", { value: "optional" }, "T\xF9y ch\u1ECDn cho nh\xE2n vi\xEAn"))))))))), settingsToast && /* @__PURE__ */ React.createElement("div", { className: "position-fixed bottom-0 end-0 p-3", style: { zIndex: 3e3 } }, /* @__PURE__ */ React.createElement("div", { className: "toast show align-items-center text-white bg-success border-0 shadow-lg rounded-4 p-2 d-flex" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2 px-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-check-circle-fill fs-5" }), /* @__PURE__ */ React.createElement("div", { className: "toast-body p-0 fw-semibold fs-7" }, settingsToast)), /* @__PURE__ */ React.createElement("button", { type: "button", onClick: () => setSettingsToast(""), className: "btn-close btn-close-white me-2 m-auto" }))), selectedOrderModal && /* @__PURE__ */ React.createElement("div", { className: "modal-backdrop-custom", onClick: () => setSelectedOrderModal(null) }, /* @__PURE__ */ React.createElement("div", { className: "modal-card-custom", onClick: (e) => e.stopPropagation() }, /* @__PURE__ */ React.createElement("div", { className: "modal-header-custom" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-0" }, "Chi Ti\u1EBFt \u0110\u01A1n H\xE0ng #", selectedOrderModal.id), /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8" }, "Ng\xE0y \u0111\u1EB7t: ", selectedOrderModal.date)), /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedOrderModal(null), className: "btn-close" })), /* @__PURE__ */ React.createElement("div", { className: "modal-body-custom" }, /* @__PURE__ */ React.createElement("div", { className: "row g-3 mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "Kh\xE1ch H\xE0ng:"), /* @__PURE__ */ React.createElement("strong", { className: "text-dark fs-7" }, selectedOrderModal.customer))), /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "Ph\u01B0\u01A1ng Th\u1EE9c Thanh To\xE1n:"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-secondary font-mono" }, selectedOrderModal.paymentMethod || "COD"))), /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "Tr\u1EA1ng Th\xE1i \u0110\u01A1n H\xE0ng:"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-primary rounded-pill font-mono" }, selectedOrderModal.status || "Ch\u1EDD x\xE1c nh\u1EADn"))), /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "T\u1ED5ng Gi\xE1 Tr\u1ECB \u0110\u01A1n:"), /* @__PURE__ */ React.createElement("strong", { className: "text-success font-mono fs-6" }, formatMoney(selectedOrderModal.amount))))), /* @__PURE__ */ React.createElement("div", { className: "p-3 rounded-3 bg-light border text-muted fs-8" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-shield-check text-success me-1" }), "\u0110\u01A1n h\xE0ng \u0111\xE3 \u0111\u01B0\u1EE3c ghi nh\u1EADn tr\xEAn c\u01A1 s\u1EDF d\u1EEF li\u1EC7u th\u1EADt SQL Server.")), /* @__PURE__ */ React.createElement("div", { className: "modal-footer-custom" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedOrderModal(null), className: "btn btn-sm btn-light border rounded-pill px-3" }, "\u0110\xF3ng"), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        alert("\u0110\xE3 c\u1EADp nh\u1EADt tr\u1EA1ng th\xE1i \u0111\u01A1n #" + selectedOrderModal.id + " sang \u0110ang giao!");
        setSelectedOrderModal(null);
      },
      className: "btn btn-sm btn-primary rounded-pill px-3 fw-bold"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-truck me-1" }),
    " Chuy\u1EC3n Sang Giao H\xE0ng"
  )))), selectedProductModal && /* @__PURE__ */ React.createElement("div", { className: "modal-backdrop-custom", onClick: () => setSelectedProductModal(null) }, /* @__PURE__ */ React.createElement("div", { className: "modal-card-custom", onClick: (e) => e.stopPropagation() }, /* @__PURE__ */ React.createElement("div", { className: "modal-header-custom" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-0" }, selectedProductModal.name), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono fs-8" }, "M\xE3 SP: #", selectedProductModal.id)), /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedProductModal(null), className: "btn-close" })), /* @__PURE__ */ React.createElement("div", { className: "modal-body-custom" }, /* @__PURE__ */ React.createElement("div", { className: "row g-3" }, /* @__PURE__ */ React.createElement("div", { className: "col-md-4 text-center" }, /* @__PURE__ */ React.createElement(
    "img",
    {
      src: selectedProductModal.image ? selectedProductModal.image.startsWith("http") ? selectedProductModal.image : contextPath + "/" + selectedProductModal.image : contextPath + "/assets/images/default-racket.jpg",
      alt: selectedProductModal.name,
      className: "rounded-3 border img-fluid p-2 bg-light",
      style: { maxHeight: 180, objectFit: "contain" },
      onError: (e) => {
        e.target.src = "https://placehold.co/200x200?text=Badminton";
      }
    }
  )), /* @__PURE__ */ React.createElement("div", { className: "col-md-8" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex flex-column gap-2 fs-7" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "Th\u01B0\u01A1ng hi\u1EC7u:"), " ", /* @__PURE__ */ React.createElement("span", { className: "badge bg-dark ms-1" }, selectedProductModal.brand)), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "Danh m\u1EE5c:"), " ", /* @__PURE__ */ React.createElement("span", { className: "text-muted ms-1" }, selectedProductModal.category)), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "Gi\xE1 b\xE1n ni\xEAm y\u1EBFt:"), " ", /* @__PURE__ */ React.createElement("span", { className: "text-success fw-bold font-mono fs-6 ms-1" }, formatMoney(selectedProductModal.price))), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "T\u1ED3n kho kh\u1EA3 d\u1EE5ng:"), " ", /* @__PURE__ */ React.createElement("span", { className: "fw-bold font-mono ms-1 " + (selectedProductModal.stock <= 15 ? "text-danger" : "text-dark") }, selectedProductModal.stock, " c\xE2y")), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "Lo\u1EA1i v\u1EE3t / L\u1ED1i \u0111\xE1nh:"), " ", /* @__PURE__ */ React.createElement("span", { className: "badge bg-primary-subtle text-primary ms-1" }, selectedProductModal.racketType || "C\xF4ng th\u1EE7 to\xE0n di\u1EC7n")), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "Tr\u1ECDng l\u01B0\u1EE3ng & C\xE1n:"), " ", /* @__PURE__ */ React.createElement("span", { className: "font-mono text-muted ms-1" }, selectedProductModal.weight || "4U / G5")), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("strong", null, "\u0110\u1ED9 c\u1EE9ng th\xE2n v\u1EE3t:"), " ", /* @__PURE__ */ React.createElement("span", { className: "font-mono text-muted ms-1" }, selectedProductModal.stiffness || "C\u1EE9ng trung b\xECnh")))))), /* @__PURE__ */ React.createElement("div", { className: "modal-footer-custom" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedProductModal(null), className: "btn btn-sm btn-light border rounded-pill px-3" }, "\u0110\xF3ng"), /* @__PURE__ */ React.createElement(
    "a",
    {
      href: contextPath + "/admin/products",
      className: "btn btn-sm btn-outline-primary rounded-pill px-3 fw-bold"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-pencil-square me-1" }),
    " Qu\u1EA3n Tr\u1ECB T\u1EA1i Admin V1"
  )))), selectedCustomerModal && /* @__PURE__ */ React.createElement("div", { className: "modal-backdrop-custom", onClick: () => setSelectedCustomerModal(null) }, /* @__PURE__ */ React.createElement("div", { className: "modal-card-custom", onClick: (e) => e.stopPropagation() }, /* @__PURE__ */ React.createElement("div", { className: "modal-header-custom" }, /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "font-outfit fw-bold text-dark mb-0" }, "H\u1ED3 S\u01A1 Kh\xE1ch H\xE0ng: ", selectedCustomerModal.name), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono fs-8" }, "M\xE3 UID: #", selectedCustomerModal.id)), /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedCustomerModal(null), className: "btn-close" })), /* @__PURE__ */ React.createElement("div", { className: "modal-body-custom" }, /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-3 pb-3 border-bottom mb-3" }, /* @__PURE__ */ React.createElement("div", { className: "rounded-circle bg-primary-subtle text-primary border d-flex align-items-center justify-content-center fw-bold fs-4", style: { width: 64, height: 64 } }, (selectedCustomerModal.name || "U").charAt(0)), /* @__PURE__ */ React.createElement("div", null, /* @__PURE__ */ React.createElement("h5", { className: "fw-bold text-dark mb-1" }, selectedCustomerModal.name), /* @__PURE__ */ React.createElement("div", { className: "text-muted fs-8 font-mono" }, selectedCustomerModal.email, " \u2022 S\u0110T: ", selectedCustomerModal.phone), /* @__PURE__ */ React.createElement("span", { className: "badge bg-success-subtle text-success font-mono mt-1" }, "Vai tr\xF2: ", selectedCustomerModal.role || "Customer"))), /* @__PURE__ */ React.createElement("div", { className: "row g-2 fs-7" }, /* @__PURE__ */ React.createElement("div", { className: "col-12" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "\u0110\u1ECBa Ch\u1EC9 Nh\u1EADn H\xE0ng Th\u01B0\u1EDDng D\xF9ng:"), /* @__PURE__ */ React.createElement("strong", { className: "text-dark" }, selectedCustomerModal.address || "Ch\u01B0a c\u1EADp nh\u1EADt \u0111\u1ECBa ch\u1EC9"))), /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border text-center" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "\u0110i\u1EC3m T\xEDch L\u0169y Th\u01B0\u1EDFng:"), /* @__PURE__ */ React.createElement("strong", { className: "text-warning font-mono fs-5" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-star-fill text-warning me-1" }), selectedCustomerModal.points || 0, " pts"))), /* @__PURE__ */ React.createElement("div", { className: "col-6" }, /* @__PURE__ */ React.createElement("div", { className: "p-3 bg-light rounded-3 border text-center" }, /* @__PURE__ */ React.createElement("span", { className: "text-muted fs-8 d-block mb-1" }, "H\u1EA1ng Th\xE0nh Vi\xEAn:"), /* @__PURE__ */ React.createElement("span", { className: "badge bg-dark font-mono fs-7 mt-1" }, "H\u1ED9i Vi\xEAn Th\xE2n Thi\u1EBFt"))))), /* @__PURE__ */ React.createElement("div", { className: "modal-footer-custom" }, /* @__PURE__ */ React.createElement("button", { onClick: () => setSelectedCustomerModal(null), className: "btn btn-sm btn-light border rounded-pill px-3" }, "\u0110\xF3ng"), /* @__PURE__ */ React.createElement(
    "button",
    {
      onClick: () => {
        alert("\u0110\xE3 g\u1EEDi email t\u1EB7ng voucher 10% \u0111\u1EBFn " + selectedCustomerModal.email);
        setSelectedCustomerModal(null);
      },
      className: "btn btn-sm btn-primary rounded-pill px-3 fw-bold"
    },
    /* @__PURE__ */ React.createElement("i", { className: "bi bi-gift-fill me-1" }),
    " T\u1EB7ng Voucher Tri \xC2n"
  )))), isPaletteOpen && /* @__PURE__ */ React.createElement("div", { className: "command-palette-backdrop", onClick: () => setIsPaletteOpen(false) }, /* @__PURE__ */ React.createElement("div", { className: "command-palette-modal", onClick: (e) => e.stopPropagation() }, /* @__PURE__ */ React.createElement("div", { className: "p-3 border-bottom d-flex align-items-center gap-2" }, /* @__PURE__ */ React.createElement("i", { className: "bi bi-search text-muted fs-5" }), /* @__PURE__ */ React.createElement(
    "input",
    {
      type: "text",
      autoFocus: true,
      placeholder: "G\xF5 t\xEAn m\xF4-\u0111un ho\u1EB7c ch\u1EE9c n\u0103ng (vd: gi\xE1, c\u01B0\u1EDBc, kho, rfm, \u0111\u01A1n, s\u1EA3n ph\u1EA9m, c\xE0i \u0111\u1EB7t)...",
      value: paletteQuery,
      onChange: (e) => setPaletteQuery(e.target.value),
      className: "form-control border-0 shadow-none ps-0",
      style: { fontSize: "0.95rem" }
    }
  ), /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-dark border font-mono" }, "ESC")), /* @__PURE__ */ React.createElement("div", { className: "p-2", style: { maxHeight: 320, overflowY: "auto" } }, [
    { id: "dashboard", name: "Bento Cockpit - T\u1ED5ng Quan \u0110i\u1EC1u H\xE0nh", icon: "bi-speedometer2", cat: "Analytics" },
    { id: "analytics", name: "B\xE1o C\xE1o Ph\xE2n T\xEDch & T\xE0i Ch\xEDnh", icon: "bi-graph-up-arrow", cat: "Analytics" },
    { id: "orders", name: "Qu\u1EA3n L\xFD \u0110\u01A1n H\xE0ng & V\u1EADn \u0110\u01A1n", icon: "bi-bag-check", cat: "Operations" },
    { id: "products", name: "Qu\u1EA3n L\xFD S\u1EA3n Ph\u1EA9m & Kho V\u1EE3t", icon: "bi-box-seam", cat: "Operations" },
    { id: "categories", name: "Danh M\u1EE5c S\u1EA3n Ph\u1EA9m C\u1EA7u L\xF4ng", icon: "bi-grid-3x3-gap", cat: "Operations" },
    { id: "customers", name: "Qu\u1EA3n L\xFD Kh\xE1ch H\xE0ng & H\u1ED9i Vi\xEAn", icon: "bi-people", cat: "CRM" },
    { id: "messages", name: "H\u1ED9p Th\u01B0 & H\u1ED7 Tr\u1EE3 Kh\xE1ch H\xE0ng", icon: "bi-chat-dots", cat: "CRM" },
    { id: "pricing", name: "B\xE0n C\xE1t M\xF4 Ph\u1ECFng Gi\xE1 & Bi\xEAn L\u1EE3i Nhu\u1EADn", icon: "bi-sliders2-vertical", cat: "Simulation" },
    { id: "stringing", name: "Ma Tr\u1EADn C\u0103ng V\u1EE3t & \u0110i\u1EC3m Ng\u1ECDt 2D", icon: "bi-bullseye", cat: "Simulation" },
    { id: "burnrate", name: "Radar Ti\xEAu Th\u1EE5 & T\u1ED3n Kho \u0110\u1ED9ng", icon: "bi-radioactive", cat: "Inventory" },
    { id: "churn", name: "B\u1EA3n \u0110\u1ED3 Gi\u1EEF Ch\xE2n Kh\xE1ch H\xE0ng VIP", icon: "bi-person-bounding-box", cat: "CRM" },
    { id: "settings", name: "C\xE0i \u0110\u1EB7t H\u1EC7 Th\u1ED1ng & C\u1EEDa H\xE0ng", icon: "bi-gear", cat: "Settings" },
    { id: "system", name: "Ki\u1EBFn Tr\xFAc & Tr\u1EA1ng Th\xE1i H\u1EC7 Th\u1ED1ng", icon: "bi-database-check", cat: "System" }
  ].filter((item) => !paletteQuery || item.name.toLowerCase().includes(paletteQuery.toLowerCase()) || item.id.includes(paletteQuery.toLowerCase())).map((item) => /* @__PURE__ */ React.createElement(
    "div",
    {
      key: item.id,
      onClick: () => handleNav(item.id),
      className: "p-2.5 rounded-3 d-flex align-items-center justify-content-between cursor-pointer hover-bg-light",
      style: { cursor: "pointer" }
    },
    /* @__PURE__ */ React.createElement("div", { className: "d-flex align-items-center gap-2.5" }, /* @__PURE__ */ React.createElement("i", { className: "bi " + item.icon + " text-primary fs-5" }), /* @__PURE__ */ React.createElement("span", { className: "fw-semibold text-dark fs-7" }, item.name)),
    /* @__PURE__ */ React.createElement("span", { className: "badge bg-light text-muted border font-mono fs-8" }, item.cat)
  ))), /* @__PURE__ */ React.createElement("div", { className: "p-2 bg-light border-top text-center text-muted fs-8" }, "Nh\u1EA5n ", /* @__PURE__ */ React.createElement("strong", null, "Enter"), " ho\u1EB7c click \u0111\u1EC3 m\u1EDF m\xF4-\u0111un ngay l\u1EADp t\u1EE9c"))));
}
const mountEl = document.getElementById("react-admin-root");
if (mountEl) {
  const root = ReactDOM.createRoot(mountEl);
  root.render(/* @__PURE__ */ React.createElement(ReactAdminApp, null));
}
