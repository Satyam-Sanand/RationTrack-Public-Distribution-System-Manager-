<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="${empty beneficiary ? 'Register Beneficiary' : 'Edit Beneficiary'}"/>
    <jsp:param name="active" value="beneficiaries"/>
</jsp:include>

<div class="d-flex align-items-center gap-2 mb-3">
    <a href="${pageContext.request.contextPath}/beneficiaries" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-arrow-left"></i>
    </a>
    <h5 class="fw-bold mb-0">${empty beneficiary ? 'Register New Beneficiary' : 'Edit Beneficiary'}</h5>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i> ${error}</div>
</c:if>

<div class="form-card">
    <form method="post" action="${pageContext.request.contextPath}/beneficiaries">
        <input type="hidden" name="action" value="${empty beneficiary ? 'add' : 'edit'}">
        <c:if test="${not empty beneficiary}">
            <input type="hidden" name="id" value="${beneficiary.id}">
        </c:if>

        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label fw-semibold">Ration Card Number <span class="text-danger">*</span></label>
                <input type="text" name="ration_card_no" class="form-control"
                       value="${beneficiary.rationCardNo}" required
                       ${not empty beneficiary ? 'readonly' : ''} placeholder="e.g. RC-2024-00123">
            </div>
            <div class="col-md-6">
                <label class="form-label fw-semibold">Head of Family Name <span class="text-danger">*</span></label>
                <input type="text" name="head_name" class="form-control"
                       value="${beneficiary.headName}" required placeholder="Full name">
            </div>
            <div class="col-md-8">
                <label class="form-label fw-semibold">Address <span class="text-danger">*</span></label>
                <textarea name="address" class="form-control" rows="2" required
                          placeholder="House no., Street, Village/Colony">${beneficiary.address}</textarea>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Ward Number</label>
                <input type="text" name="ward_no" class="form-control"
                       value="${beneficiary.wardNo}" placeholder="e.g. Ward 12">
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Category <span class="text-danger">*</span></label>
                <select name="category" class="form-select" required>
                    <option value="">-- Select --</option>
                    <option value="APL" ${beneficiary.category == 'APL' ? 'selected' : ''}>APL – Above Poverty Line</option>
                    <option value="BPL" ${beneficiary.category == 'BPL' ? 'selected' : ''}>BPL – Below Poverty Line</option>
                    <option value="AAY" ${beneficiary.category == 'AAY' ? 'selected' : ''}>AAY – Antyodaya Anna Yojana</option>
                </select>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Family Members <span class="text-danger">*</span></label>
                <input type="number" name="family_members" class="form-control" min="1" max="20"
                       value="${empty beneficiary ? 1 : beneficiary.familyMembers}" required>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Mobile Number</label>
                <input type="tel" name="mobile" class="form-control"
                       value="${beneficiary.mobile}" placeholder="10-digit number" maxlength="15">
            </div>
            <div class="col-md-6">
                <label class="form-label fw-semibold">Aadhaar Number</label>
                <input type="text" name="aadhar_no" class="form-control"
                       value="${beneficiary.aadharNo}" placeholder="12-digit Aadhaar" maxlength="16">
            </div>
            <c:if test="${not empty beneficiary}">
            <div class="col-md-6 d-flex align-items-end">
                <div class="form-check mb-2">
                    <input class="form-check-input" type="checkbox" name="is_active" id="isActive"
                           ${beneficiary.active ? 'checked' : ''}>
                    <label class="form-check-label" for="isActive">Active Beneficiary</label>
                </div>
            </div>
            </c:if>
        </div>

        <hr class="my-4">
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary px-4">
                <i class="bi bi-check-lg me-1"></i> ${empty beneficiary ? 'Register' : 'Update'}
            </button>
            <a href="${pageContext.request.contextPath}/beneficiaries" class="btn btn-outline-secondary px-4">Cancel</a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp"/>
