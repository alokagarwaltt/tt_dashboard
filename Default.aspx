<!-- <%@ Page Language="C#" AutoEventWireup="true" %> -->
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ATS Admin Dashboard | Hiring Storyboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
    <link rel="stylesheet" href="styles.css?v=20260331-5" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="app-shell">
            <main class="app-main">
                <header class="tt-navbar">
                    <div class="tt-brand-wrap">
                        <img src="https://www.talentrackr.com/assets/img/clientimg/logo-dark.png" alt="Talentrackr" class="tt-brand-logo" />
                    </div>
                    <div class="tt-nav-actions">
                        <button type="button" class="tt-nav-btn">Admin</button>
                        <button type="button" class="tt-nav-btn">Vendors</button>
                        <button type="button" class="tt-nav-btn">BU</button>
                        <button type="button" class="tt-nav-btn">Candidates</button>
                        <button type="button" class="tt-nav-btn">Requisitions</button>
                        <button type="button" class="tt-nav-btn">Users</button>
                        <button type="button" class="tt-nav-btn">Reports</button>
                        <button type="button" class="tt-nav-btn">Onboarding</button>
                        <button type="button" class="tt-nav-btn">Approvals</button>
                    </div>
                    <div class="tt-support-wrap">
                        <div class="tt-support-title">Support Talentrackr</div>
                        <div class="tt-support-role">(Admin)</div>
                    </div>
                </header>

                <section class="filter-strip container-fluid">
                    <div class="row g-2 align-items-end">
                        <div class="col-12 col-md-3 col-xl-2">
                            <label class="filter-label" for="dateRangeFilter">Date Range</label>
                            <select id="dateRangeFilter" class="form-select form-select-sm">
                                <option value="7d">Last 7 days</option>
                                <option value="30d" selected>Last 30 days</option>
                                <option value="90d">Last 90 days</option>
                                <option value="custom">Custom range</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-3 col-xl-2">
                            <label class="filter-label" for="departmentFilter">Department</label>
                            <select id="departmentFilter" class="form-select form-select-sm">
                                <option value="all" selected>All Departments</option>
                                <option value="engineering">Engineering</option>
                                <option value="product">Product</option>
                                <option value="design">Design</option>
                                <option value="operations">Operations</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-auto d-flex align-items-end">
                            <button id="applyFiltersBtn" type="button" class="btn btn-sm btn-primary me-2">Apply Filters</button>
                            <button id="resetFiltersBtn" type="button" class="btn btn-sm btn-outline-secondary">Reset</button>
                        </div>
                        <div class="col-6 col-md-3 col-xl-2 custom-date-wrap d-none">
                            <label class="filter-label" for="startDateFilter">Start Date</label>
                            <input id="startDateFilter" type="date" class="form-control form-control-sm" />
                        </div>
                        <div class="col-6 col-md-3 col-xl-2 custom-date-wrap d-none">
                            <label class="filter-label" for="endDateFilter">End Date</label>
                            <input id="endDateFilter" type="date" class="form-control form-control-sm" />
                        </div>
                        <div class="col-12 col-xl-auto ms-xl-auto d-flex align-items-end justify-content-xl-end mt-2 mt-xl-0">
                            <button id="exportSnapshotBtn" type="button" class="btn btn-sm btn-primary">
                                <i class="fa-solid fa-file-export me-1"></i>Export Snapshot
                            </button>
                        </div>
                    </div>
                </section>

                <div class="container-fluid section-space">
                    <section id="section-hiring-pulse" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">1</span> Hiring Pulse</h2>
                            <p>What is happening right now in hiring operations.</p>
                        </div>
                        <div id="hiringPulseGrid" class="row g-3"></div>
                    </section>

                    <section id="section-journey" class="story-section journey-hero">
                        <div class="section-header">
                            <h2><span class="section-index">2</span> Hiring Journey Funnel</h2>
                            <p>Where the pipeline stands from requisition demand to final hire.</p>
                        </div>
                        <div class="full-journey-rail mb-3">
                            <span>Requisition</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Approval</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Sourcing</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Screening</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Interview</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Offer</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Approval</span><i class="fa-solid fa-chevron-right"></i>
                            <span>Onboarding</span>
                        </div>
                        <div id="funnelCards" class="row g-3 mb-3"></div>
                        <div class="card shadow-soft border-0">
                            <div class="card-body chart-body-lg">
                                <canvas id="journeyVolumeChart"></canvas>
                            </div>
                        </div>
                    </section>

                    <section id="section-bottleneck" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">3</span> Bottleneck Detector</h2>
                            <p>What is going wrong and where candidates are getting stuck.</p>
                        </div>
                        <div id="bottleneckGrid" class="row g-3"></div>
                    </section>

                    <section id="section-action-center" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">4</span> Action Center</h2>
                            <p>Immediate execution queue for recruiting admins.</p>
                        </div>
                        <div class="card shadow-soft border-0">
                            <div class="card-body p-0">
                                <div id="actionCenterList"></div>
                            </div>
                        </div>
                    </section>

                    <section id="section-req-intel" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">5</span> Requisition Intelligence</h2>
                            <p>Why demand and approvals shape downstream pipeline velocity.</p>
                        </div>
                        <div class="card shadow-soft border-0">
                            <div class="table-responsive">
                                <table class="table req-table align-middle mb-0">
                                    <thead>
                                        <tr>
                                            <th>Job Title</th>
                                            <th>Hiring Manager</th>
                                            <th>Approval Status</th>
                                            <th>Assigned Recruiter</th>
                                            <th>No. of Candidates</th>
                                        </tr>
                                    </thead>
                                    <tbody id="requisitionTableBody"></tbody>
                                </table>
                            </div>
                        </div>
                    </section>

                    <section id="section-candidate-flow" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">6</span> Candidate Flow Insights</h2>
                            <p>Why volume quality and source mix influence throughput.</p>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Candidates by Source</div>
                                    <div class="card-body chart-body-sm"><canvas id="sourcePieChart"></canvas></div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Candidates by Stage</div>
                                    <div class="card-body chart-body-sm"><canvas id="stageBarChart"></canvas></div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Candidates by Recruiter</div>
                                    <div class="card-body chart-body-sm"><canvas id="recruiterBarChart"></canvas></div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="section-interview-health" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">7</span> Interview Health</h2>
                            <p>Interview scheduling and feedback quality control.</p>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-body">
                                        <div class="metric-title">Interviews Today</div>
                                        <div class="metric-value" id="interviewsTodayMetric"></div>
                                        <div class="metric-sub">Scheduled across 3 active panels</div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-body">
                                        <div class="metric-title">Pending Feedback</div>
                                        <div class="metric-value" id="pendingFeedbackMetric"></div>
                                        <div class="metric-sub">More than 24 hours old</div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-4">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-body">
                                        <div class="metric-title">Avg Feedback Turnaround</div>
                                        <div class="metric-value" id="feedbackTatMetric"></div>
                                        <div class="metric-sub">Target: under 18 hours</div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="card shadow-soft border-0">
                                    <div class="card-header custom-card-header">Interview Timeline</div>
                                    <div class="card-body">
                                        <div id="interviewTimeline" class="timeline-list"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="section-offer-pipeline" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">8</span> Offer Pipeline</h2>
                            <p>Conversion from interview closure to accepted offer.</p>
                        </div>
                        <div id="offerPipelineGrid" class="row g-3"></div>
                    </section>

                    <section id="section-onboarding" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">9</span> Onboarding Status</h2>
                            <p>Final story outcome from accepted offer to joining readiness.</p>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-lg-4"><div class="card shadow-soft border-0 h-100"><div class="card-body"><div class="metric-title">Candidates Joined</div><div id="joinedCount" class="metric-value"></div></div></div></div>
                            <div class="col-12 col-lg-4"><div class="card shadow-soft border-0 h-100"><div class="card-body"><div class="metric-title">Onboarding In Progress</div><div id="onboardingInProgressCount" class="metric-value"></div></div></div></div>
                            <div class="col-12 col-lg-4"><div class="card shadow-soft border-0 h-100"><div class="card-body"><div class="metric-title">Documents Pending</div><div id="documentsPendingCount" class="metric-value"></div></div></div></div>
                            <div class="col-12">
                                <div class="card shadow-soft border-0">
                                    <div class="card-header custom-card-header">Onboarding Checklist Queue</div>
                                    <div class="card-body p-0">
                                        <div id="onboardingQueueList"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="section-trends" class="story-section">
                        <div class="section-header">
                            <h2><span class="section-index">10</span> Trend and Performance Analytics</h2>
                            <p>Are we improving over time and where execution quality differs.</p>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-lg-6">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Hiring Trend</div>
                                    <div class="card-body chart-body-md"><canvas id="hiringTrendChart"></canvas></div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Time to Hire Trend</div>
                                    <div class="card-body chart-body-md"><canvas id="timeToHireTrendChart"></canvas></div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Source Performance</div>
                                    <div class="card-body chart-body-md"><canvas id="sourcePerformanceChart"></canvas></div>
                                </div>
                            </div>
                            <div class="col-12 col-lg-6">
                                <div class="card shadow-soft border-0 h-100">
                                    <div class="card-header custom-card-header">Recruiter Performance</div>
                                    <div class="card-body chart-body-md"><canvas id="recruiterPerformanceChart"></canvas></div>
                                </div>
                            </div>
                        </div>
                    </section>

                    <section id="section-activity-feed" class="story-section mb-4">
                        <div class="section-header">
                            <h2><span class="section-index">11</span> Activity Feed</h2>
                            <p>Real-time visibility into approvals, movement, and recruiter actions.</p>
                        </div>
                        <div class="card shadow-soft border-0">
                            <div class="card-body p-0">
                                <div class="activity-feed-scroll">
                                    <div id="activityFeedList"></div>
                                </div>
                                <div class="activity-feed-controls">
                                    <div class="rows-per-page">
                                        <label for="activityFeedRowsPerPageSelect">Rows per page:</label>
                                        <select id="activityFeedRowsPerPageSelect" class="form-select">
                                            <option value="5">5</option>
                                            <option value="10">10</option>
                                            <option value="15">15</option>
                                            <option value="20">20</option>
                                        </select>
                                    </div>
                                    <div class="pagination-controls">
                                        <button id="activityFeedPrevBtn" class="btn btn-sm btn-outline-secondary">Previous</button>
                                        <span id="activityFeedPageInfo" class="page-info">Page 1 of 1</span>
                                        <button id="activityFeedNextBtn" class="btn btn-sm btn-outline-secondary">Next</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                </div>
            </main>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="script.js?v=20260331-8"></script>
</body>
</html>
