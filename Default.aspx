<!-- <%@ Page Language="C#" AutoEventWireup="true" %> -->
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ATS Admin — Execution Hub</title>
    <!-- Google Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="styles.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-wrapper">
            
            <!-- Sidebar (Freshteam/Zoho Style) -->
            <aside class="sidebar">
                <div class="sidebar-logo">
                    <i class="fa-solid fa-layer-group me-2"></i> HR Suite
                </div>
                
                <nav class="sidebar-nav">
                    <div class="nav-section-title">Execution</div>
                    <div class="nav-item active">
                        <i class="fa-solid fa-desktop"></i>
                        <span>Dashboard</span>
                    </div>
                    <div class="nav-item">
                        <i class="fa-solid fa-list-check"></i>
                        <span>My Tasks</span>
                        <span class="nav-badge">5</span>
                    </div>
                    <div class="nav-item">
                        <i class="fa-solid fa-calendar-check"></i>
                        <span>Interviews</span>
                    </div>
                    
                    <div class="nav-section-title mt-4">Recruitment</div>
                    <div class="nav-item">
                        <i class="fa-solid fa-briefcase"></i>
                        <span>Jobs</span>
                    </div>
                    <div class="nav-item">
                        <i class="fa-solid fa-users"></i>
                        <span>Candidates</span>
                    </div>
                    <div class="nav-item">
                        <i class="fa-solid fa-file-contract"></i>
                        <span>Offers</span>
                    </div>

                    <div class="nav-section-title mt-4">Analytics</div>
                    <div class="nav-item">
                        <i class="fa-solid fa-chart-pie"></i>
                        <span>Reports</span>
                    </div>
                    <div class="nav-item">
                        <i class="fa-solid fa-handshake"></i>
                        <span>Vendors</span>
                    </div>
                </nav>
            </aside>

            <!-- Main Workspace -->
            <main class="main-area">
                
                <!-- Top Header -->
                <header class="top-header">
                    <div class="header-search">
                        <i class="fa-solid fa-magnifying-glass text-muted"></i>
                        <input type="text" placeholder="Search candidates, jobs or requisitions..." />
                    </div>
                    <div class="header-actions">
                        <button type="button" class="icon-btn"><i class="fa-solid fa-plus"></i></button>
                        <button type="button" class="icon-btn">
                            <i class="fa-regular fa-bell"></i>
                            <span class="badge-dot"></span>
                        </button>
                        <div class="user-profile">
                            <div class="avatar">AK</div>
                            <span class="fw-bold" style="font-size: 0.875rem">Amit Kumar</span>
                            <i class="fa-solid fa-angle-down text-muted" style="font-size: 0.75rem"></i>
                        </div>
                    </div>
                </header>

                <div class="dashboard-content">

                    <!-- Welcome & Quick Export -->
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                        <div>
                            <h1 style="font-size: 1.25rem;">Execution Control Center</h1>
                            <div style="color: var(--gray-600); font-size: 0.875rem; margin-top: 0.25rem;">Snapshot of hiring operations and pending approvals.</div>
                        </div>
                        <button type="button" class="action-btn" style="background: var(--primary); color: white; border-color: var(--primary)">
                            <i class="fa-solid fa-download me-2"></i> Export Report
                        </button>
                    </div>

                    <!-- 1. SMART KPI ROW -->
                    <div class="kpi-row">
                        <div class="kpi-card">
                            <div class="kpi-title">Open Jobs</div>
                            <div class="kpi-value">34</div>
                            <div class="kpi-trend up"><i class="fa-solid fa-arrow-up"></i> 12% <span class="kpi-subtext">vs last week</span></div>
                        </div>
                        <div class="kpi-card">
                            <div class="kpi-title">Total Candidates</div>
                            <div class="kpi-value">845</div>
                            <div class="kpi-trend up"><i class="fa-solid fa-arrow-up"></i> 5% <span class="kpi-subtext">vs last week</span></div>
                        </div>
                        <div class="kpi-card">
                            <div class="kpi-title">In Pipeline</div>
                            <div class="kpi-value">210</div>
                            <div class="kpi-trend neutral"><i class="fa-solid fa-minus"></i> 0% <span class="kpi-subtext">steady</span></div>
                        </div>
                        <div class="kpi-card">
                            <div class="kpi-title">Offers Released</div>
                            <div class="kpi-value">18</div>
                            <div class="kpi-trend up"><i class="fa-solid fa-arrow-up"></i> +4 <span class="kpi-subtext">this month</span></div>
                        </div>
                        <div class="kpi-card">
                            <div class="kpi-title">Offers Accepted</div>
                            <div class="kpi-value">14</div>
                            <div class="kpi-trend down"><i class="fa-solid fa-arrow-down"></i> -2 <span class="kpi-subtext">since August</span></div>
                        </div>
                        <div class="kpi-card">
                            <div class="kpi-title">Avg Time to Hire</div>
                            <div class="kpi-value">24d</div>
                            <div class="kpi-trend up"><i class="fa-solid fa-arrow-down"></i> -3d <span class="kpi-subtext">improving</span></div>
                        </div>
                    </div>

                    <!-- 2. EXECUTION GRID (Left: Pipeline & Approvals | Right: Action & Tasks) -->
                    <div class="execution-grid">
                        
                        <!-- Left Column (Main Focus) -->
                        <div>
                            <!-- Pipeline Performance Funnel -->
                            <div class="panel" style="margin-bottom: 1.5rem;">
                                <div class="panel-header">
                                    <div class="panel-title"><i class="fa-solid fa-filter text-primary"></i> Pipeline Performance</div>
                                    <select class="action-btn" style="border:none; background:transparent"><option>All Departments</option></select>
                                </div>
                                <div class="panel-body">
                                    <div class="pipeline-wrapper">
                                        <div class="pipeline-stage">
                                            <div class="pipeline-box">
                                                <div class="stage-count">845</div>
                                                <div class="stage-name">Applied</div>
                                            </div>
                                            <div class="pipeline-connector"></div>
                                        </div>
                                        <div class="pipeline-stage">
                                            <div class="pipeline-box active">
                                                <div class="stage-count">240</div>
                                                <div class="stage-name">Screening</div>
                                                <div class="conversion-rate">28% Conv.</div>
                                            </div>
                                            <div class="pipeline-connector"></div>
                                            <div class="drop-off-rate"><i class="fa-solid fa-caret-down"></i> 72% Drop</div>
                                        </div>
                                        <div class="pipeline-stage">
                                            <div class="pipeline-box">
                                                <div class="stage-count">95</div>
                                                <div class="stage-name">Interview</div>
                                                <div class="conversion-rate">39% Conv.</div>
                                            </div>
                                            <div class="pipeline-connector"></div>
                                            <div class="drop-off-rate"><i class="fa-solid fa-caret-down"></i> 61% Drop</div>
                                        </div>
                                        <div class="pipeline-stage">
                                            <div class="pipeline-box">
                                                <div class="stage-count">18</div>
                                                <div class="stage-name">Offer</div>
                                                <div class="conversion-rate">18% Conv.</div>
                                            </div>
                                            <div class="pipeline-connector"></div>
                                            <div class="drop-off-rate"><i class="fa-solid fa-caret-down"></i> 82% Drop</div>
                                        </div>
                                        <div class="pipeline-stage">
                                            <div class="pipeline-box">
                                                <div class="stage-count">14</div>
                                                <div class="stage-name">Hired</div>
                                                <div class="conversion-rate">77% Acc.</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Requisition & Approval Tracker -->
                            <div class="panel">
                                <div class="panel-header">
                                    <div class="panel-title"><i class="fa-solid fa-file-signature text-success"></i> Requisition Approvals</div>
                                    <button class="action-btn">View All</button>
                                </div>
                                <div class="panel-body" style="padding: 0">
                                    <table class="data-table">
                                        <thead>
                                            <tr>
                                                <th>Requisition / Role</th>
                                                <th>Hiring Manager</th>
                                                <th>Assigned To</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td><div class="fw-bold text-primary">REQ-1042</div><div style="font-size: 0.75rem">Sr. Frontend Eng</div></td>
                                                <td>Vikram Sharma</td>
                                                <td>Amit Kumar</td>
                                                <td><span class="status-badge pending">Manager Approval</span></td>
                                                <td><button class="action-btn">Nudge</button></td>
                                            </tr>
                                            <tr>
                                                <td><div class="fw-bold text-primary">REQ-1045</div><div style="font-size: 0.75rem">Product Designer</div></td>
                                                <td>Priya Patel</td>
                                                <td>Neha Singh</td>
                                                <td><span class="status-badge approved">Approved</span></td>
                                                <td><button class="action-btn">Publish</button></td>
                                            </tr>
                                            <tr>
                                                <td><div class="fw-bold text-primary">REQ-1048</div><div style="font-size: 0.75rem">QA Lead</div></td>
                                                <td>Rahul Dev</td>
                                                <td>Unassigned</td>
                                                <td><span class="status-badge rejected">Budget Blocked</span></td>
                                                <td><button class="action-btn">Review</button></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <!-- Right Column (Sidebar Widgets) -->
                        <div>
                            <!-- ACTION CENTER (Highest Priority) -->
                            <div class="panel action-center" style="margin-bottom: 1.5rem;">
                                <div class="panel-header">
                                    <div class="panel-title"><i class="fa-solid fa-bolt text-warning"></i> Action Center</div>
                                </div>
                                <div class="panel-body" style="padding: 1rem;">
                                    <div class="action-list">
                                        <div class="action-item critical">
                                            <div class="action-icon"><i class="fa-solid fa-triangle-exclamation"></i></div>
                                            <div class="action-details">
                                                <div class="action-title">Feedback Overdue</div>
                                                <div class="action-meta">2 Candidates • Interviwed 48h ago</div>
                                            </div>
                                            <button class="action-btn">Follow up</button>
                                        </div>
                                        <div class="action-item warning">
                                            <div class="action-icon"><i class="fa-regular fa-clock"></i></div>
                                            <div class="action-details">
                                                <div class="action-title">Interviews Pending</div>
                                                <div class="action-meta">5 Candidates in 'To Schedule'</div>
                                            </div>
                                            <button class="action-btn">Schedule</button>
                                        </div>
                                        <div class="action-item info">
                                            <div class="action-icon"><i class="fa-solid fa-file-invoice"></i></div>
                                            <div class="action-details">
                                                <div class="action-title">Offer Negotiation</div>
                                                <div class="action-meta">Karthik R. • SDE II</div>
                                            </div>
                                            <button class="action-btn">Review</button>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Interview Timiline -->
                            <div class="panel">
                                <div class="panel-header">
                                    <div class="panel-title"><i class="fa-regular fa-calendar-check text-info"></i> Today's Interviews</div>
                                </div>
                                <div class="panel-body" style="padding: 1rem 1.5rem">
                                    <div class="timeline">
                                        <div class="timeline-event today">
                                            <div class="timeline-time">11:00 AM</div>
                                            <div class="timeline-card">
                                                <div class="timeline-card-title">Anjali Verma <span class="badge badge-success float-end rounded" style="font-size:0.6rem; padding: 0.1rem 0.3rem">Ongoing</span></div>
                                                <div class="timeline-card-subtitle">L1 Tech • Panel: Vikram S.</div>
                                            </div>
                                        </div>
                                        <div class="timeline-event rescheduled">
                                            <div class="timeline-time">02:30 PM</div>
                                            <div class="timeline-card">
                                                <div class="timeline-card-title">Rohan Gupta</div>
                                                <div class="timeline-card-subtitle text-warning fw-bold"><i class="fa-solid fa-clock-rotate-left"></i> Rescheduled to Tomorrow</div>
                                            </div>
                                        </div>
                                        <div class="timeline-event">
                                            <div class="timeline-time">04:00 PM</div>
                                            <div class="timeline-card">
                                                <div class="timeline-card-title">Sneha Iyer</div>
                                                <div class="timeline-card-subtitle">HR Round • Panel: Amit K.</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>

                    <!-- 3. SECONDARY DATA ROW (Grid 3) -->
                    <div class="grid-3">
                        <!-- Candidate Snapshots -->
                        <div class="panel">
                            <div class="panel-header">
                                <div class="panel-title">Hot Candidates</div>
                                <button class="action-btn">See All</button>
                            </div>
                            <div class="panel-body" style="padding: 1rem">
                                <div class="candidate-list">
                                    <div class="candidate-list-item">
                                        <div class="candidate-info-wrapper">
                                            <div class="avatar" style="width: 28px; height: 28px; font-size:0.7rem">MD</div>
                                            <div>
                                                <div class="candidate-name">Manish Desai</div>
                                                <div class="candidate-role">SDE II • <span class="status-badge active">Offer Stage</span></div>
                                            </div>
                                        </div>
                                        <button class="icon-btn" style="color:var(--primary)"><i class="fa-solid fa-arrow-right-long"></i></button>
                                    </div>
                                    <div class="candidate-list-item">
                                        <div class="candidate-info-wrapper">
                                            <div class="avatar" style="width: 28px; height: 28px; font-size:0.7rem; background: var(--success)">PS</div>
                                            <div>
                                                <div class="candidate-name">Priya Singh</div>
                                                <div class="candidate-role">UX Lead • <span class="status-badge pending">Final Round</span></div>
                                                <div class="star-rating"><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star-half-stroke"></i></div>
                                            </div>
                                        </div>
                                        <button class="icon-btn" style="color:var(--primary)"><i class="fa-solid fa-arrow-right-long"></i></button>
                                    </div>
                                    <div class="candidate-list-item">
                                        <div class="candidate-info-wrapper">
                                            <div class="avatar" style="width: 28px; height: 28px; font-size:0.7rem; background: var(--info)">AK</div>
                                            <div>
                                                <div class="candidate-name">Arjun Kapoor</div>
                                                <div class="candidate-role">Product Mgr • <span class="status-badge" style="background:var(--gray-200)">Screening</span></div>
                                            </div>
                                        </div>
                                        <button class="icon-btn" style="color:var(--primary)"><i class="fa-solid fa-arrow-right-long"></i></button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Vendor / Source Insight (Indian Edge) -->
                        <div class="panel">
                            <div class="panel-header">
                                <div class="panel-title">Source Insights <i class="fa-solid fa-circle-question text-muted" style="font-size:0.75rem; margin-left:0.5rem"></i></div>
                            </div>
                            <div class="panel-body" style="display:flex; flex-direction:column;">
                                <div class="chart-container-sm" style="height: 160px; margin-bottom: 1.5rem">
                                    <canvas id="sourceChart"></canvas>
                                </div>
                                <div style="border-top: 1px solid var(--gray-100); padding-top: 1rem;">
                                    <div class="progress-meta"><span>Naukri.com (Portal)</span><span class="fw-bold">35%</span></div>
                                    <div class="progress-bar-bg"><div class="progress-bar-fill" style="width: 35%"></div></div>
                                    
                                    <div class="progress-meta"><span>ABC Consultants (Vendor)</span><span class="fw-bold text-danger">10%</span></div>
                                    <div class="progress-bar-bg" style="margin-bottom:0"><div class="progress-bar-fill" style="width: 10%; background: var(--danger)"></div></div>
                                </div>
                            </div>
                        </div>

                        <!-- Recruiter Performance & Activity -->
                        <div class="panel">
                            <div class="panel-header">
                                <div class="panel-title">Team Activity</div>
                            </div>
                            <div class="panel-body activity-feed" style="overflow-y:auto; padding: 1rem">
                                <div class="timeline">
                                    <div class="feed-item">
                                        <div class="feed-icon"><i class="fa-solid fa-user-check text-success"></i></div>
                                        <div class="feed-content">
                                            <span class="feed-user">Neha Singh</span> offered <span class="fw-bold">Manish Desai</span>.
                                            <span class="feed-time">10 mins ago</span>
                                        </div>
                                    </div>
                                    <div class="feed-item">
                                        <div class="feed-icon"><i class="fa-solid fa-calendar-plus text-primary"></i></div>
                                        <div class="feed-content">
                                            <span class="feed-user">Amit Kumar</span> scheduled interview with <span class="fw-bold">Anjali Verma</span>.
                                            <span class="feed-time">1 hr ago</span>
                                        </div>
                                    </div>
                                    <div class="feed-item">
                                        <div class="feed-icon"><i class="fa-solid fa-file-signature text-warning"></i></div>
                                        <div class="feed-content">
                                            <span class="feed-user">Vikram Sharma</span> approved requisition <span class="text-primary">REQ-1045</span>.
                                            <span class="feed-time">2 hrs ago</span>
                                        </div>
                                    </div>
                                    <div class="feed-item">
                                        <div class="feed-icon"><i class="fa-solid fa-user-xmark text-danger"></i></div>
                                        <div class="feed-content">
                                            <span class="feed-user">System</span> auto-rejected 5 candidates for REQ-1048.
                                            <span class="feed-time">Yesterday</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

            </main>
        </div>
    </form>

    <!-- Chart JS -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="script.js"></script>
</body>
</html>
