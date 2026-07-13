<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Beneficiaries"/>
    <jsp:param name="active" value="beneficiaries"/>
</jsp:include>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold mb-0">Beneficiary Registry</h5>
    <a href="${pageContext.request.contextPath}/beneficiaries?action=add" class="btn btn-primary btn-sm">
        <i class="bi bi-person-plus me-1"></i> Register New
    </a>
</div>

<c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle me-1"></i> ${success}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i> ${error}</div>
</c:if>

<!-- Search -->
<form method="get" action="${pageContext.request.contextPath}/beneficiaries" class="mb-3">
    <input type="hidden" name="action" value="search">
    <div class="input-group" style="max-width:400px;">
        <input type="text" name="q" class="form-control" placeholder="Search by name, ration card, or mobile..."
               value="${searchQuery}">
        <button class="btn btn-outline-secondary" type="submit"><i class="bi bi-search"></i></button>
        <c:if test="${not empty searchQuery}">
            <a href="${pageContext.request.contextPath}/beneficiaries" class="btn btn-outline-danger"><i class="bi bi-x"></i></a>
        </c:if>
    </div>
</form>

<div class="card table-card">
    <div class="card-body p-0">
        <table class="table table-hover mb-0">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Ration Card No.</th>
                    <th>Head of Family</th>
                    <th>Category</th>
                    <th>Members</th>
                    <th>Ward</th>
                    <th>Mobile</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty beneficiaries}">
                        <tr><td colspan="9" class="text-center text-muted py-4">No beneficiaries found.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="b" items="${beneficiaries}" varStatus="i">
                        <tr>
                            <td class="text-muted small">${i.count}</td>
                            <td><code>${b.rationCardNo}</code></td>
                            <td class="fw-semibold">${b.headName}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${b.category == 'APL'}"><span class="badge badge-apl">${b.category}</span></c:when>
                                    <c:when test="${b.category == 'BPL'}"><span class="badge badge-bpl">${b.category}</span></c:when>
                                    <c:otherwise><span class="badge badge-aay">${b.category}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${b.familyMembers}</td>
                            <td>${b.wardNo}</td>
                            <td>${b.mobile}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${b.active}"><span class="badge bg-success">Active</span></c:when>
                                    <c:otherwise><span class="badge bg-secondary">Inactive</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/beneficiaries?action=edit&id=${b.id}"
                                   class="btn btn-xs btn-outline-primary btn-sm me-1" title="Edit">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <c:if test="${b.active}">
                                <a href="${pageContext.request.contextPath}/beneficiaries?action=deactivate&id=${b.id}"
                                   class="btn btn-xs btn-outline-danger btn-sm"
                                   onclick="return confirm('Deactivate this beneficiary?')" title="Deactivate">
                                    <i class="bi bi-slash-circle"></i>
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
