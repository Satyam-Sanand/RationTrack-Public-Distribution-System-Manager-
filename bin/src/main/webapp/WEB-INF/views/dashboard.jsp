<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Dashboard"/>
    <jsp:param name="active" value="dashboard"/>
</jsp:include>

<!-- Stat Cards -->
<div class="row g-3 mb-4">
    <div class="col-md-3">
        <div class="card stat-card h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="icon-box" style="background:#e8f5e9;color:#1a6b3c;">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold">${totalBeneficiaries}</div>
                    <div class="text-muted small">Total Beneficiaries</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="icon-box" style="background:#e3f2fd;color:#1565c0;">
                    <i class="bi bi-bag-check-fill"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold">${distThisMonth}</div>
                    <div class="text-muted small">Distributions This Month</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="icon-box" style="background:#fff3e0;color:#e65100;">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold text-warning">${lowStockItems.size()}</div>
                    <div class="text-muted small">Low Stock Alerts</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="icon-box" style="background:#fce4ec;color:#c62828;">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold">${stocks.size()}</div>
                    <div class="text-muted small">Commodities Tracked</div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Category Breakdown -->
<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="card stat-card">
            <div class="card-body text-center py-3">
                <div class="fs-3 fw-bold text-primary">${aplCount}</div>
                <span class="badge badge-apl px-3 py-2">APL Beneficiaries</span>
                <div class="text-muted small mt-1">Above Poverty Line</div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card stat-card">
            <div class="card-body text-center py-3">
                <div class="fs-3 fw-bold text-warning">${bplCount}</div>
                <span class="badge badge-bpl px-3 py-2">BPL Beneficiaries</span>
                <div class="text-muted small mt-1">Below Poverty Line</div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card stat-card">
            <div class="card-body text-center py-3">
                <div class="fs-3 fw-bold text-danger">${aayCount}</div>
                <span class="badge badge-aay px-3 py-2">AAY Beneficiaries</span>
                <div class="text-muted small mt-1">Antyodaya Anna Yojana</div>
            </div>
        </div>
    </div>
</div>

<div class="row g-3">
    <!-- Stock Status -->
    <div class="col-md-7">
        <div class="card table-card">
            <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
                <h6 class="mb-0 fw-semibold"><i class="bi bi-box-seam me-2"></i>Current Stock Status</h6>
                <a href="${pageContext.request.contextPath}/stock" class="btn btn-sm btn-outline-secondary">Manage</a>
            </div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th>Commodity</th>
                            <th>Quantity</th>
                            <th>Threshold</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${stocks}">
                        <tr class="${s.lowStock ? 'low-stock' : ''}">
                            <td>${s.commodityName}</td>
                            <td>${s.quantityKg} ${s.unit}</td>
                            <td>${s.thresholdKg} ${s.unit}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${s.lowStock}">
                                        <span class="badge bg-warning text-dark"><i class="bi bi-exclamation-triangle"></i> Low</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-success">OK</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Monthly Summary -->
    <div class="col-md-5">
        <div class="card table-card h-100">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-semibold"><i class="bi bi-bar-chart me-2"></i>Monthly Summary – ${currentMonth}</h6>
            </div>
            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty monthlySummary}">
                        <div class="text-center text-muted py-4">
                            <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                            No distributions recorded this month.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table mb-0">
                            <thead>
                                <tr>
                                    <th>Commodity</th>
                                    <th>Total Dist.</th>
                                    <th>Recipients</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="row" items="${monthlySummary}">
                                <tr>
                                    <td>${row[0]}</td>
                                    <td>${row[1]} kg</td>
                                    <td>${row[2]}</td>
                                </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="mt-4 d-flex gap-2 flex-wrap">
    <a href="${pageContext.request.contextPath}/beneficiaries?action=add" class="btn btn-primary">
        <i class="bi bi-person-plus me-1"></i> Register Beneficiary
    </a>
    <a href="${pageContext.request.contextPath}/distribution?action=new" class="btn btn-success">
        <i class="bi bi-bag-plus me-1"></i> New Distribution
    </a>
    <a href="${pageContext.request.contextPath}/stock" class="btn btn-warning">
        <i class="bi bi-plus-circle me-1"></i> Update Stock
    </a>
    <a href="${pageContext.request.contextPath}/distribution?action=pending" class="btn btn-outline-secondary">
        <i class="bi bi-hourglass me-1"></i> Pending Collections
    </a>
</div>

<jsp:include page="footer.jsp"/>
