<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="${view == 'pending' ? 'Pending Collections' : 'Distribution Records'}"/>
    <jsp:param name="active" value="${view == 'pending' ? 'pending' : 'distribution'}"/>
</jsp:include>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold mb-0">${view == 'pending' ? 'Pending Collections' : 'Distribution Records'}</h5>
    <a href="${pageContext.request.contextPath}/distribution?action=new&month=${currentMonth}"
       class="btn btn-primary btn-sm">
        <i class="bi bi-bag-plus me-1"></i> New Distribution
    </a>
</div>

<c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle me-1"></i> ${success}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- Month Filter -->
<form method="get" action="${pageContext.request.contextPath}/distribution" class="mb-3 d-flex align-items-center gap-2">
    <c:if test="${view == 'pending'}"><input type="hidden" name="action" value="pending"></c:if>
    <label class="fw-semibold small">Filter by Month:</label>
    <input type="month" name="month" class="form-control" style="max-width:180px;" value="${currentMonth}">
    <button class="btn btn-outline-secondary btn-sm">Apply</button>
    <span class="text-muted small">Showing: <strong>${currentMonth}</strong></span>
</form>

<div class="card table-card">
    <div class="card-body p-0">
        <table class="table table-hover mb-0">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Ration Card</th>
                    <th>Beneficiary</th>
                    <th>Category</th>
                    <th>Commodity</th>
                    <th>Qty Given</th>
                    <th>Month</th>
                    <th>Collection Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty records}">
                        <tr><td colspan="9" class="text-center text-muted py-4">
                            <i class="bi bi-inbox fs-2 d-block mb-1"></i>
                            No records found for ${currentMonth}.
                        </td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="r" items="${records}" varStatus="i">
                        <tr>
                            <td class="text-muted small">${i.count}</td>
                            <td><code>${r.rationCardNo}</code></td>
                            <td class="fw-semibold">${r.beneficiaryName}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.category == 'APL'}"><span class="badge badge-apl">${r.category}</span></c:when>
                                    <c:when test="${r.category == 'BPL'}"><span class="badge badge-bpl">${r.category}</span></c:when>
                                    <c:otherwise><span class="badge badge-aay">${r.category}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${r.commodityName}</td>
                            <td><strong>${r.quantityGiven}</strong> kg</td>
                            <td>${r.monthYear}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.collected}">
                                        <span class="badge bg-success"><i class="bi bi-check-circle"></i> Collected</span>
                                        <div class="text-muted" style="font-size:0.7rem;">${r.collectedOn}</div>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark"><i class="bi bi-hourglass-split"></i> Pending</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${!r.collected}">
                                <a href="${pageContext.request.contextPath}/distribution?action=collect&id=${r.id}&month=${currentMonth}"
                                   class="btn btn-sm btn-outline-success"
                                   onclick="return confirm('Mark as collected?')">
                                    <i class="bi bi-check2"></i> Collect
                                </a>
                                </c:if>
                            </td>
                        </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp"/>
