document.addEventListener('DOMContentLoaded', () => {
  // Chart Colors (Zoho / Freshteam style)
  const colors = {
    primary: '#0067ff',
    success: '#28a745',
    warning: '#ffc107',
    danger: '#dc3545',
    info: '#17a2b8',
    grid: '#e9ecef',
    text: '#6c757d'
  };

  const commonOptions = {
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
      legend: { display: false },
      tooltip: {
        backgroundColor: '#212529',
        padding: 10,
        titleFont: { family: "'Inter', sans-serif", weight: 600 },
        bodyFont: { family: "'Inter', sans-serif" }
      }
    },
    scales: {
      x: {
        grid: { display: false },
        ticks: { color: colors.text, font: { size: 10 } }
      },
      y: {
        grid: { color: colors.grid, drawBorder: false },
        ticks: { color: colors.text, font: { size: 10 } }
      }
    }
  };

  // 1. Applications per Job (Bar Chart)
  const ctxApps = document.getElementById('appsChart');
  if (ctxApps) {
    new Chart(ctxApps, {
      type: 'bar',
      data: {
        labels: ['SDE II', 'Prod Mgr', 'UX Lead', 'QA Eng', 'HR Exec'],
        datasets: [{
          label: 'Applications',
          data: [142, 85, 45, 110, 60],
          backgroundColor: colors.primary,
          borderRadius: 4,
          barPercentage: 0.6
        }]
      },
      options: commonOptions
    });
  }

  // 2. Source of Hire (Doughnut Chart - Indian context)
  const ctxSource = document.getElementById('sourceChart');
  if (ctxSource) {
    new Chart(ctxSource, {
      type: 'doughnut',
      data: {
        labels: ['Naukri.com', 'LinkedIn', 'Emp Referrals', 'Campus', 'Vendors'],
        datasets: [{
          data: [35, 25, 20, 10, 10],
          backgroundColor: [
            colors.primary,
            colors.info,
            colors.success,
            colors.warning,
            colors.danger
          ],
          borderWidth: 0,
          hoverOffset: 4
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        cutout: '70%',
        plugins: {
          legend: {
            display: true,
            position: 'right',
            labels: {
              usePointStyle: true,
              boxWidth: 8,
              font: { family: "'Inter', sans-serif", size: 11 }
            }
          }
        }
      }
    });
  }

  // 3. Hiring Trend (Line Chart)
  const ctxTrend = document.getElementById('trendChart');
  if (ctxTrend) {
    new Chart(ctxTrend, {
      type: 'line',
      data: {
        labels: ['Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep'],
        datasets: [{
          label: 'Hired',
          data: [12, 18, 15, 24, 20, 28],
          borderColor: colors.success,
          backgroundColor: 'rgba(40, 167, 69, 0.1)',
          fill: true,
          tension: 0.3,
          pointBackgroundColor: '#fff',
          pointBorderWidth: 2,
          pointRadius: 4
        }]
      },
      options: commonOptions
    });
  }
});
