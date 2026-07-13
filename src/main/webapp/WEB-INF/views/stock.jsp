<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Stock Inventory"/>
    <jsp:param name="active" value="stock"/>
</jsp:include>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold mb-0">Stock Inventory</h5>
    <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#addCommodityModal">
        <i class="bi bi-plus-circle me-1"></i> Add Commodity
    </button>
</div>

<c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle me-1"></i> ${success}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i> ${error}</div>
</c:if>

<!-- Low stock alert -->
<c:if test="${not empty lowStocks}">
    <div class="alert alert-warning d-flex align-items-center gap-2 mb-3">
        <i class="bi bi-exclamation-triangle-fill fs-5"></i>
        <strong>${lowStocks.size()} item(s) below threshold:</strong>
        <c:forEach var="s" items="${lowStocks}">
            <span class="badge bg-warning text-dark">${s.commodityName} (${s.quantityKg} ${s.unit})</span>
        </c:forEach>
    </div>
</c:if>

<div class="card table-card mb-4">
    <div class="card-body p-0">
        <table class="table table-hover mb-0">
            <thead>
                <tr>
                    <th>Commodity</th>
                    <th>Available Stock</th>
                    <th>Low Stock Threshold</th>
                    <th>Status</th>
                    <th>Last Updated</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="s" items="${stocks}">
                <tr class="${s.lowStock ? 'low-stock' : ''}">
                    <td class="fw-semibold">${s.commodityName}</td>
                    <td>
                        <span class="fs-5 fw-bold ${s.lowStock ? 'text-warning' : 'text-success'}">${s.quantityKg}</span>
                        <span class="text-muted small"> ${s.unit}</span>
                    </td>
                    <td>${s.thresholdKg} ${s.unit}</td>
                    <td>
                        <c:choose>
                            <c:when test="${s.lowStock}">
                                <span class="badge bg-warning text-dark"><i class="bi bi-exclamation-triangle"></i> Low Stock</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-success"><i class="bi bi-check-circle"></i> Adequate</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-muted small">${s.lastUpdated}</td>
                    <td>
                        <button class="btn btn-sm btn-success me-1"
                                data-bs-toggle="modal" data-bs-target="#inwardModal"
                                data-id="${s.id}" data-name="${s.commodityName}" data-unit="${s.unit}"
                                onclick="setModalData('inward', this)">
                            <i class="bi bi-plus-lg"></i> Add Stock
                        </button>
                        <button class="btn btn-sm btn-outline-danger"
                                data-bs-toggle="modal" data-bs-target="#outwardModal"
                                data-id="${s.id}" data-name="${s.commodityName}" data-unit="${s.unit}"
                                onclick="setModalData('outward', this)">
                            <i class="bi bi-dash-lg"></i> Deduct
                        </button>
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Inward Modal -->
<div class="modal fade" id="inwardModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/stock">
                <input type="hidden" name="action" value="inward">
                <input type="hidden" name="commodity_id" id="inward_commodity_id">
                <div class="modal-header">
                    <h5 class="modal-title">Add Stock – <span id="inward_name"></span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Quantity (<span id="inward_unit"></span>) <span class="text-danger">*</span></label>
                        <input type="number" name="quantity" class="form-control" min="0.01" step="0.01" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Remarks</label>
                        <input type="text" name="remarks" class="form-control" placeholder="e.g. Monthly supply received">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-success">Add to Stock</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Outward Modal -->
<div class="modal fade" id="outwardModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/stock">
                <input type="hidden" name="action" value="outward">
                <input type="hidden" name="commodity_id" id="outward_commodity_id">
                <div class="modal-header">
                    <h5 class="modal-title">Deduct Stock – <span id="outward_name"></span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Quantity (<span id="outward_unit"></span>) <span class="text-danger">*</span></label>
                        <input type="number" name="quantity" class="form-control" min="0.01" step="0.01" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Remarks</label>
                        <input type="text" name="remarks" class="form-control" placeholder="e.g. Manual adjustment">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger">Deduct from Stock</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Add Commodity Modal -->
<div class="modal fade" id="addCommodityModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/stock">
                <input type="hidden" name="action" value="add_commodity">
                <div class="modal-header">
                    <h5 class="modal-title">Add New Commodity</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Commodity Name <span class="text-danger">*</span></label>
                        <input type="text" name="commodity_name" class="form-control" required placeholder="e.g. Pulses">
                    </div>
                    <div class="row g-2">
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Unit <span class="text-danger">*</span></label>
                            <select name="unit" class="form-select" required>
                                <option value="kg">kg</option>
                                <option value="litre">litre</option>
                                <option value="quintal">quintal</option>
                                <option value="unit">unit</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Initial Qty <span class="text-danger">*</span></label>
                            <input type="number" name="quantity_kg" class="form-control" min="0" step="0.01" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Threshold <span class="text-danger">*</span></label>
                            <input type="number" name="threshold_kg" class="form-control" min="0" step="0.01" required>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Commodity</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function setModalData(type, el) {
    document.getElementById(type + '_commodity_id').value = el.dataset.id;
    document.getElementById(type + '_name').textContent = el.dataset.name;
    document.getElementById(type + '_unit').textContent = el.dataset.unit;
}
</script>

<jsp:include page="footer.jsp"/>
