document.addEventListener('DOMContentLoaded', function () {
  const baseData = {
    kpis: [
      { key: 'openRequisitions', label: 'Open Requisitions', value: 42, trendDirection: 'up', trendValue: '+8%', subtext: 'vs last week', icon: 'fa-folder-open' },
      { key: 'activeCandidates', label: 'Active Candidates', value: 384, trendDirection: 'up', trendValue: '+5%', subtext: 'vs last week', icon: 'fa-users' },
      { key: 'interviewsOngoing', label: 'Interviews Ongoing', value: 29, trendDirection: 'flat', trendValue: '0%', subtext: 'stable throughput', icon: 'fa-calendar-check' },
      { key: 'offersPipeline', label: 'Offers in Pipeline', value: 21, trendDirection: 'up', trendValue: '+3', subtext: 'new in 7 days', icon: 'fa-file-signature' },
      { key: 'avgTimeToHire', label: 'Avg Time to Hire', value: 27, suffix: ' days', trendDirection: 'down', trendValue: '-2 days', subtext: 'faster than last month', icon: 'fa-stopwatch' }
    ],
    funnel: [
      { stage: 'Requisition', count: 42, conversion: 100, dropOff: 0 },
      { stage: 'Sourcing', count: 620, conversion: 46, dropOff: 54 },
      { stage: 'Screening', count: 284, conversion: 32, dropOff: 68 },
      { stage: 'Interview', count: 91, conversion: 24, dropOff: 76 },
      { stage: 'Offer', count: 22, conversion: 19, dropOff: 81 },
      { stage: 'Hired', count: 14, conversion: 64, dropOff: 36 }
    ],
    bottlenecks: [
      { severity: 'critical', title: 'Candidates stuck in Screening', count: 18, days: 6 },
      { severity: 'warning', title: 'Requisitions pending approval', count: 7, days: 4 },
      { severity: 'warning', title: 'Interviews not scheduled', count: 11, days: 3 },
      { severity: 'critical', title: 'Offers pending approval', count: 5, days: 5 }
    ],
    actions: [
      { type: 'critical', title: 'Pending Requisition Approvals', detail: '7 requests await L2 approval from Finance', cta: 'Approve' },
      { type: 'warning', title: 'Feedback Pending from Hiring Managers', detail: '12 interview scorecards are older than 24h', cta: 'View' },
      { type: 'warning', title: 'Interviews to Schedule', detail: '11 shortlisted candidates need panel slots', cta: 'Schedule' },
      { type: 'info', title: 'Candidates Awaiting Next Step', detail: '16 candidates ready for offer or closure', cta: 'View' }
    ],
    requisitions: [
      { title: 'Senior Backend Engineer', manager: 'Vikram Sharma', status: 'L2', recruiter: 'Amit Kumar', candidates: 34 },
      { title: 'Product Designer', manager: 'Priya Patel', status: 'Approved', recruiter: 'Neha Singh', candidates: 21 },
      { title: 'QA Automation Lead', manager: 'Rahul Dev', status: 'L1', recruiter: 'Shreya Nair', candidates: 19 },
      { title: 'Data Analyst', manager: 'Nitin Verma', status: 'Approved', recruiter: 'Amit Kumar', candidates: 27 },
      { title: 'Talent Acquisition Partner', manager: 'Sonal Jain', status: 'L2', recruiter: 'Ritu Arora', candidates: 15 }
    ],
    interviewHealth: {
      interviewsToday: 29,
      pendingFeedback: 12,
      avgFeedbackTurnaround: '21 hrs',
      timeline: [
        { time: '10:00 AM', person: 'Anjali Verma', detail: 'L2 Backend with Panel A', status: 'Ongoing' },
        { time: '12:30 PM', person: 'Rohit Singh', detail: 'Product Case Round', status: 'Scheduled' },
        { time: '03:00 PM', person: 'Mansi Iyer', detail: 'Design Portfolio Review', status: 'Rescheduled' },
        { time: '05:15 PM', person: 'Karan Mehta', detail: 'HR Final Round', status: 'Scheduled' }
      ]
    },
    offers: [
      { label: 'Offers in Approval', value: 5 },
      { label: 'Offers Sent', value: 17 },
      { label: 'Offers Accepted', value: 12 },
      { label: 'Drop-off %', value: '18%' }
    ],
    onboarding: {
      joined: 9,
      inProgress: 6,
      documentsPending: 4,
      queue: [
        { candidate: 'Riya Kulkarni', role: 'Senior Backend Engineer', progress: 'Background verification pending', status: 'warning' },
        { candidate: 'Aakash Batra', role: 'Data Analyst', progress: 'Document upload incomplete', status: 'critical' },
        { candidate: 'Sneha Menon', role: 'Product Designer', progress: 'IT assets provisioned', status: 'ok' }
      ]
    },
    trends: {
      months: ['Oct', 'Nov', 'Dec', 'Jan', 'Feb', 'Mar'],
      hires: [8, 10, 9, 13, 12, 14],
      timeToHire: [33, 32, 31, 30, 29, 27],
      sourcePerformance: {
        labels: ['Vendor', 'Career Page', 'Referral'],
        values: [22, 38, 40]
      },
      recruiterPerformance: {
        labels: ['Amit', 'Neha', 'Ritu', 'Shreya'],
        values: [13, 11, 8, 9]
      },
      candidateBySource: {
        labels: ['Vendor', 'Career Page', 'Referral'],
        values: [114, 148, 122]
      },
      candidateByStage: {
        labels: ['Sourcing', 'Screening', 'Interview', 'Offer'],
        values: [620, 284, 91, 22]
      },
      candidateByRecruiter: {
        labels: ['Amit', 'Neha', 'Ritu', 'Shreya'],
        values: [97, 88, 71, 76]
      }
    },
    activity: [
      { user: 'Priya Patel', action: 'approved requisition for Product Designer', timestamp: '9 mins ago', icon: 'fa-file-circle-check' },
      { user: 'Amit Kumar', action: 'moved Arjun Kapoor to Interview stage', timestamp: '24 mins ago', icon: 'fa-arrow-right-arrow-left' },
      { user: 'Neha Singh', action: 'sent offer to Anjali Verma', timestamp: '1 hr ago', icon: 'fa-file-signature' },
      { user: 'Vikram Sharma', action: 'submitted interview feedback for Rohit Singh', timestamp: '2 hrs ago', icon: 'fa-comment-dots' },
      { user: 'System', action: 'flagged 5 candidates overdue in screening', timestamp: 'Today 08:15 AM', icon: 'fa-triangle-exclamation' },
      { user: 'Ravi Patel', action: 'scheduled interview for Sarah Mitchell', timestamp: '3 hrs ago', icon: 'fa-calendar' },
      { user: 'Deepak Verma', action: 'updated job description for Senior Engineer', timestamp: '4 hrs ago', icon: 'fa-pen' },
      { user: 'Priya Patel', action: 'rejected candidate Marcus Johnson', timestamp: '5 hrs ago', icon: 'fa-circle-xmark' },
      { user: 'Neha Singh', action: 'sent offer to Priya Desai', timestamp: '6 hrs ago', icon: 'fa-file-signature' },
      { user: 'Vikram Sharma', action: 'moved David Chen to Offer stage', timestamp: '7 hrs ago', icon: 'fa-arrow-right-arrow-left' },
      { user: 'Amit Kumar', action: 'approved offer for Emily Rodriguez', timestamp: '8 hrs ago', icon: 'fa-file-circle-check' },
      { user: 'System', action: 'reminded Priya Patel of pending approvals', timestamp: 'Yesterday 04:30 PM', icon: 'fa-bell' },
      { user: 'Ravi Patel', action: 'assigned Jessica Lee to recruiter queue', timestamp: 'Yesterday 02:15 PM', icon: 'fa-user-plus' },
      { user: 'Deepak Verma', action: 'closed requisition for Marketing Manager', timestamp: 'Yesterday 10:45 AM', icon: 'fa-circle-check' }
    ]
  };

  const filters = {
    dateRange: '30d',
    department: 'all'
  };

  const pagination = {
    currentPage: 1,
    rowsPerPage: 5
  };

  let charts = {};

  const colors = {
    blue: '#0a66c2',
    green: '#1e9e67',
    yellow: '#f2b706',
    red: '#d44a4a',
    ink: '#44516a',
    line: '#e5ebf5'
  };

  function getMultiplier() {
    const rangeMap = { '7d': 0.86, '30d': 1, '90d': 1.2, custom: 1.07 };
    const deptMap = { all: 1, engineering: 1.14, product: 0.92, design: 0.84, operations: 0.76 };
    return (rangeMap[filters.dateRange] || 1) * (deptMap[filters.department] || 1);
  }

  function scaleNumber(value) {
    const scaled = Math.max(0, Math.round(value * getMultiplier()));
    return scaled;
  }

  function trendClass(direction) {
    if (direction === 'up') {
      return 'up';
    }
    if (direction === 'down') {
      return 'down';
    }
    return 'flat';
  }

  function renderKpis() {
    const host = document.getElementById('hiringPulseGrid');
    host.innerHTML = '';

    baseData.kpis.forEach(function (kpi) {
      const value = kpi.suffix ? scaleNumber(kpi.value) + kpi.suffix : scaleNumber(kpi.value);
      const col = document.createElement('div');
      col.className = 'col-12 col-sm-6 col-lg-4 col-xxl';
      col.innerHTML = [
        '<div class="kpi-card" data-kpi="' + kpi.key + '">',
        '  <div class="kpi-top">',
        '    <span class="kpi-label">' + kpi.label + '</span>',
        '    <i class="fa-solid ' + kpi.icon + ' text-primary"></i>',
        '  </div>',
        '  <div class="kpi-value">' + value + '</div>',
        '  <div class="kpi-trend ' + trendClass(kpi.trendDirection) + '"><i class="fa-solid fa-arrow-trend-' + (kpi.trendDirection === 'down' ? 'down' : 'up') + ' me-1"></i>' + kpi.trendValue + '</div>',
        '  <div class="kpi-sub">' + kpi.subtext + '</div>',
        '</div>'
      ].join('');
      host.appendChild(col);
    });

    document.querySelectorAll('.kpi-card').forEach(function (card) {
      card.addEventListener('click', function () {
        document.querySelectorAll('.kpi-card').forEach(function (item) {
          item.classList.remove('active');
        });
        card.classList.add('active');
      });
    });
  }

  function renderFunnelCards() {
    const host = document.getElementById('funnelCards');
    host.innerHTML = '';

    baseData.funnel.forEach(function (stage) {
      const col = document.createElement('div');
      col.className = 'col-12 col-md-6 col-xl-2';
      col.innerHTML = [
        '<div class="funnel-card">',
        '  <div class="funnel-name">' + stage.stage + '</div>',
        '  <div class="funnel-count">' + scaleNumber(stage.count) + '</div>',
        '  <div class="funnel-meta">Conversion: ' + stage.conversion + '%</div>',
        '  <div class="funnel-meta">Drop-off: ' + stage.dropOff + '%</div>',
        '</div>'
      ].join('');
      host.appendChild(col);
    });
  }

  function renderBottlenecks() {
    const host = document.getElementById('bottleneckGrid');
    host.innerHTML = '';

    baseData.bottlenecks.forEach(function (item) {
      const col = document.createElement('div');
      col.className = 'col-12 col-md-6 col-xl-3';
      col.innerHTML = [
        '<div class="bottleneck-card ' + item.severity + '">',
        '  <div class="bottleneck-title">' + item.title + '</div>',
        '  <div class="bottleneck-meta"><strong>' + scaleNumber(item.count) + '</strong> records affected</div>',
        '  <div class="bottleneck-meta">Average stuck time: <strong>' + item.days + ' days</strong></div>',
        '</div>'
      ].join('');
      host.appendChild(col);
    });
  }

  function renderActions() {
    const host = document.getElementById('actionCenterList');
    host.innerHTML = '';

    baseData.actions.forEach(function (action) {
      const row = document.createElement('div');
      row.className = 'action-row';
      row.innerHTML = [
        '<div>',
        '  <div class="action-label">' + action.title + '</div>',
        '  <div class="action-sub">' + action.detail + '</div>',
        '</div>',
        '<div><span class="action-tag ' + action.type + '"><i class="fa-solid fa-circle"></i>' + action.type.toUpperCase() + '</span></div>',
        '<div class="text-md-end"><button type="button" class="btn btn-sm btn-outline-primary">' + action.cta + '</button></div>'
      ].join('');
      host.appendChild(row);
    });
  }

  function renderRequisitions() {
    const host = document.getElementById('requisitionTableBody');
    host.innerHTML = '';

    baseData.requisitions.forEach(function (req) {
      const tr = document.createElement('tr');
      const statusClass = req.status === 'Approved' ? 'status-approved' : (req.status === 'L2' ? 'status-l2' : 'status-l1');
      tr.innerHTML = [
        '<td><strong>' + req.title + '</strong></td>',
        '<td>' + req.manager + '</td>',
        '<td><span class="status-pill ' + statusClass + '">' + req.status + '</span></td>',
        '<td>' + req.recruiter + '</td>',
        '<td>' + scaleNumber(req.candidates) + '</td>'
      ].join('');
      host.appendChild(tr);
    });
  }

  function renderInterviewHealth() {
    document.getElementById('interviewsTodayMetric').textContent = scaleNumber(baseData.interviewHealth.interviewsToday);
    document.getElementById('pendingFeedbackMetric').textContent = scaleNumber(baseData.interviewHealth.pendingFeedback);
    document.getElementById('feedbackTatMetric').textContent = baseData.interviewHealth.avgFeedbackTurnaround;

    const host = document.getElementById('interviewTimeline');
    host.innerHTML = '';
    baseData.interviewHealth.timeline.forEach(function (item) {
      const badgeClass = item.status === 'Ongoing' ? 'bg-success-subtle text-success-emphasis' : (item.status === 'Rescheduled' ? 'bg-warning-subtle text-warning-emphasis' : 'bg-primary-subtle text-primary-emphasis');
      const row = document.createElement('div');
      row.className = 'timeline-item';
      row.innerHTML = [
        '<div class="timeline-time">' + item.time + '</div>',
        '<div>',
        '  <div class="timeline-person">' + item.person + '</div>',
        '  <div class="timeline-detail">' + item.detail + '</div>',
        '</div>',
        '<span class="badge rounded-pill ' + badgeClass + '">' + item.status + '</span>'
      ].join('');
      host.appendChild(row);
    });
  }

  function renderOffers() {
    const host = document.getElementById('offerPipelineGrid');
    host.innerHTML = '';

    baseData.offers.forEach(function (item) {
      const col = document.createElement('div');
      col.className = 'col-12 col-md-6 col-xl-3';
      col.innerHTML = [
        '<div class="offer-card">',
        '  <div class="offer-label">' + item.label + '</div>',
        '  <div class="offer-value">' + (typeof item.value === 'number' ? scaleNumber(item.value) : item.value) + '</div>',
        '</div>'
      ].join('');
      host.appendChild(col);
    });
  }

  function renderOnboarding() {
    document.getElementById('joinedCount').textContent = scaleNumber(baseData.onboarding.joined);
    document.getElementById('onboardingInProgressCount').textContent = scaleNumber(baseData.onboarding.inProgress);
    document.getElementById('documentsPendingCount').textContent = scaleNumber(baseData.onboarding.documentsPending);

    const host = document.getElementById('onboardingQueueList');
    host.innerHTML = '';

    baseData.onboarding.queue.forEach(function (item) {
      const badgeClass = item.status === 'critical' ? 'bg-danger-subtle text-danger-emphasis' : (item.status === 'warning' ? 'bg-warning-subtle text-warning-emphasis' : 'bg-success-subtle text-success-emphasis');
      const row = document.createElement('div');
      row.className = 'queue-row';
      row.innerHTML = [
        '<div>',
        '  <div class="queue-title">' + item.candidate + ' - ' + item.role + '</div>',
        '  <div class="queue-sub">' + item.progress + '</div>',
        '</div>',
        '<span class="badge rounded-pill ' + badgeClass + '">' + item.status.toUpperCase() + '</span>',
        '<button type="button" class="btn btn-sm btn-outline-primary">View</button>'
      ].join('');
      host.appendChild(row);
    });
  }

  function renderActivityFeed() {
    const host = document.getElementById('activityFeedList');
    if (!host) return;
    host.innerHTML = '';

    const totalItems = baseData.activity.length;
    const totalPages = Math.ceil(totalItems / pagination.rowsPerPage);
    const startIndex = (pagination.currentPage - 1) * pagination.rowsPerPage;
    const endIndex = startIndex + pagination.rowsPerPage;
    const paginatedItems = baseData.activity.slice(startIndex, endIndex);

    console.log('Rendering page ' + pagination.currentPage + ' with ' + paginatedItems.length + ' items (total pages: ' + totalPages + ')');

    paginatedItems.forEach(function (item) {
      const row = document.createElement('div');
      row.className = 'feed-row';
      row.innerHTML = [
        '<div class="d-flex align-items-center gap-3">',
        '  <span class="feed-icon"><i class="fa-solid ' + item.icon + '"></i></span>',
        '  <div>',
        '    <div class="feed-title">' + item.user + '</div>',
        '    <div class="feed-sub">' + item.action + '</div>',
        '  </div>',
        '</div>',
        '<span class="feed-stamp">' + item.timestamp + '</span>',
        '<button type="button" class="btn btn-sm btn-outline-secondary">View</button>'
      ].join('');
      host.appendChild(row);
    });

    updatePaginationControls(totalPages);
  }

  function updatePaginationControls(totalPages) {
    const prevBtn = document.getElementById('activityFeedPrevBtn');
    const nextBtn = document.getElementById('activityFeedNextBtn');
    const pageInfo = document.getElementById('activityFeedPageInfo');

    if (prevBtn && nextBtn && pageInfo) {
      prevBtn.disabled = pagination.currentPage === 1;
      nextBtn.disabled = pagination.currentPage === totalPages || totalPages === 0;
      pageInfo.textContent = 'Page ' + pagination.currentPage + ' of ' + totalPages;
    }
  }

  function lineOptions() {
    return {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: { display: false },
        tooltip: {
          backgroundColor: '#18253a',
          titleFont: { family: 'Manrope', weight: '700' },
          bodyFont: { family: 'Manrope' }
        }
      },
      scales: {
        x: {
          grid: { display: false },
          ticks: { color: colors.ink }
        },
        y: {
          grid: { color: colors.line },
          ticks: { color: colors.ink },
          beginAtZero: true
        }
      }
    };
  }

  function destroyCharts() {
    Object.keys(charts).forEach(function (name) {
      if (charts[name]) {
        charts[name].destroy();
      }
    });
    charts = {};
  }

  function buildCharts() {
    destroyCharts();

    const trend = baseData.trends;
    const multiplier = getMultiplier();
    const scaledHires = trend.hires.map(function (v) { return Math.max(1, Math.round(v * multiplier)); });
    const scaledStageValues = trend.candidateByStage.values.map(function (v) { return Math.max(1, Math.round(v * multiplier)); });
    const scaledSource = trend.candidateBySource.values.map(function (v) { return Math.max(1, Math.round(v * multiplier)); });
    const scaledRecruiter = trend.candidateByRecruiter.values.map(function (v) { return Math.max(1, Math.round(v * multiplier)); });

    charts.journeyVolume = new Chart(document.getElementById('journeyVolumeChart'), {
      type: 'bar',
      data: {
        labels: baseData.funnel.map(function (item) { return item.stage; }),
        datasets: [{
          label: 'Candidates',
          data: baseData.funnel.map(function (item) { return scaleNumber(item.count); }),
          backgroundColor: ['#dcecff', '#cae2ff', '#b4d7ff', '#99c9ff', '#7bb8f5', '#4f9de5'],
          borderRadius: 8
        }]
      },
      options: lineOptions()
    });

    charts.sourcePie = new Chart(document.getElementById('sourcePieChart'), {
      type: 'doughnut',
      data: {
        labels: trend.candidateBySource.labels,
        datasets: [{
          data: scaledSource,
          backgroundColor: ['#0a66c2', '#1e9e67', '#f2b706']
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        cutout: '64%',
        plugins: {
          legend: {
            position: 'bottom',
            labels: { boxWidth: 10, font: { family: 'Manrope' } }
          }
        }
      }
    });

    charts.stageBar = new Chart(document.getElementById('stageBarChart'), {
      type: 'bar',
      data: {
        labels: trend.candidateByStage.labels,
        datasets: [{
          label: 'Candidates',
          data: scaledStageValues,
          backgroundColor: '#0a66c2',
          borderRadius: 8
        }]
      },
      options: lineOptions()
    });

    charts.recruiterBar = new Chart(document.getElementById('recruiterBarChart'), {
      type: 'bar',
      data: {
        labels: trend.candidateByRecruiter.labels,
        datasets: [{
          label: 'Candidates',
          data: scaledRecruiter,
          backgroundColor: '#1e9e67',
          borderRadius: 8
        }]
      },
      options: lineOptions()
    });

    charts.hiringTrend = new Chart(document.getElementById('hiringTrendChart'), {
      type: 'line',
      data: {
        labels: trend.months,
        datasets: [{
          label: 'Hires',
          data: scaledHires,
          borderColor: '#0a66c2',
          backgroundColor: 'rgba(10, 102, 194, 0.13)',
          fill: true,
          tension: 0.35
        }]
      },
      options: lineOptions()
    });

    charts.timeToHire = new Chart(document.getElementById('timeToHireTrendChart'), {
      type: 'line',
      data: {
        labels: trend.months,
        datasets: [{
          label: 'Days',
          data: trend.timeToHire,
          borderColor: '#d44a4a',
          backgroundColor: 'rgba(212, 74, 74, 0.12)',
          fill: true,
          tension: 0.3
        }]
      },
      options: lineOptions()
    });

    charts.sourcePerformance = new Chart(document.getElementById('sourcePerformanceChart'), {
      type: 'bar',
      data: {
        labels: trend.sourcePerformance.labels,
        datasets: [{
          label: 'Hire Conversion %',
          data: trend.sourcePerformance.values,
          backgroundColor: ['#0a66c2', '#1e9e67', '#f2b706'],
          borderRadius: 8
        }]
      },
      options: lineOptions()
    });

    charts.recruiterPerformance = new Chart(document.getElementById('recruiterPerformanceChart'), {
      type: 'bar',
      data: {
        labels: trend.recruiterPerformance.labels,
        datasets: [{
          label: 'Closures',
          data: trend.recruiterPerformance.values.map(function (v) { return Math.max(1, Math.round(v * multiplier)); }),
          backgroundColor: '#3e7dd3',
          borderRadius: 8
        }]
      },
      options: lineOptions()
    });
  }

  function toggleCustomDateRange() {
    const show = filters.dateRange === 'custom';
    document.querySelectorAll('.custom-date-wrap').forEach(function (item) {
      item.classList.toggle('d-none', !show);
    });
  }

  function bindFilterEvents() {
    const dateRangeFilter = document.getElementById('dateRangeFilter');
    const departmentFilter = document.getElementById('departmentFilter');
    const applyBtn = document.getElementById('applyFiltersBtn');
    const resetBtn = document.getElementById('resetFiltersBtn');

    dateRangeFilter.addEventListener('change', function () {
      filters.dateRange = dateRangeFilter.value;
      toggleCustomDateRange();
    });

    departmentFilter.addEventListener('change', function () {
      filters.department = departmentFilter.value;
    });

    applyBtn.addEventListener('click', function () {
      renderAll();
    });

    resetBtn.addEventListener('click', function () {
      filters.dateRange = '30d';
      filters.department = 'all';
      dateRangeFilter.value = '30d';
      departmentFilter.value = 'all';
      document.getElementById('startDateFilter').value = '';
      document.getElementById('endDateFilter').value = '';
      toggleCustomDateRange();
      renderAll();
    });
  }

  function renderAll() {
    renderKpis();
    renderFunnelCards();
    renderBottlenecks();
    renderActions();
    renderRequisitions();
    renderInterviewHealth();
    renderOffers();
    renderOnboarding();
    renderActivityFeed();
    buildCharts();
  }

  bindFilterEvents();
  
  // Pagination event listeners
  const rowsSelectElement = document.getElementById('activityFeedRowsPerPageSelect');
  const prevBtnElement = document.getElementById('activityFeedPrevBtn');
  const nextBtnElement = document.getElementById('activityFeedNextBtn');

  if (rowsSelectElement) {
    rowsSelectElement.addEventListener('change', function () {
      pagination.rowsPerPage = parseInt(this.value);
      pagination.currentPage = 1;
      renderActivityFeed();
    });
  }

  if (prevBtnElement) {
    prevBtnElement.addEventListener('click', function (e) {
      e.preventDefault();
      const totalPages = Math.ceil(baseData.activity.length / pagination.rowsPerPage);
      if (pagination.currentPage > 1) {
        pagination.currentPage -= 1;
        renderActivityFeed();
      }
    });
  }

  if (nextBtnElement) {
    nextBtnElement.addEventListener('click', function (e) {
      e.preventDefault();
      const totalPages = Math.ceil(baseData.activity.length / pagination.rowsPerPage);
      if (pagination.currentPage < totalPages) {
        pagination.currentPage += 1;
        renderActivityFeed();
      }
    });
  }

  toggleCustomDateRange();
  renderAll();
});
