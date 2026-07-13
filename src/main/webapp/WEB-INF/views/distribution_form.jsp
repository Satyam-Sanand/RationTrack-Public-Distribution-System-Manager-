<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="New Distribution"/>
    <jsp:param name="active" value="distribution"/>
</jsp:include>

<div class="d-flex align-items-center gap-2 mb-3">
    <a href="${pageContext.request.contextPath}/distribution" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-arrow-left"></i>
    </a>
    <h5 class="fw-bold mb-0">Record New Distribution</h5>
</div>

<c:if test="${not empty error}">
    <div class="alert alert-danger"><i class="bi bi-exclamation-circle me-1"></i> ${error}</div>
</c:if>

<div class="form-card" style="max-width:680px;">
    <form method="post" action="${pageContext.request.contextPath}/distribution">

        <div class="mb-3">
            <label class="form-label fw-semibold">Month – Year <span class="text-danger">*</span></label>
            <input type="month" name="month_year" class="form-control" value="${currentMonth}" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Beneficiary <span class="text-danger">*</span></label>
            <select name="beneficiary_id" id="beneficiary_select" class="form-select" required onchange="updateEntitlement()">
                <option value="">-- Select Beneficiary --</option>
                <c:forEach var="b" items="${beneficiaries}">
                    <option value="${b.id}"
                            data-category="${b.category}"
                            data-members="${b.familyMembers}"
                            data-card="${b.rationCardNo}">
                        ${b.headName} (${b.rationCardNo}) – ${b.category} – ${b.familyMembers} members
                    </option>
                </c:forEach>
            </select>
            <div id="beneficiary_info" class="mt-1 text-muted small"></div>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Commodity <span class="text-danger">*</span></label>
            <select name="commodity_id" id="commodity_select" class="form-select" required onchange="updateEntitlement()">
                <option value="">-- Select Commodity --</option>
                <c:forEach var="s" items="${stocks}">
                    <option value="${s.id}" data-available="${s.quantityKg}" data-unit="${s.unit}">
                        ${s.commodityName} (Available: ${s.quantityKg} ${s.unit})
                    </option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Quantity to Give (kg / unit) <span class="text-danger">*</span></label>
            <div class="input-group">
                <input type="number" name="quantity_given" id="qty_input" class="form-control"
                       min="0.01" step="0.01" required placeholder="Enter quantity">
                <button type="button" class="btn btn-outline-secondary" id="auto_fill_btn"
                        onclick="autoFillQuantity()" style="display:none;">
                    <i class="bi bi-magic"></i> Auto-fill Entitlement
                </button>
            </div>
            <div id="entitlement_hint" class="mt-1 text-success small fw-semibold"></div>
        </div>

        <div class="mb-4">
            <label class="form-label">Remarks</label>
            <input type="text" name="remarks" class="form-control" placeholder="Optional notes">
        </div>

        <hr>
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary px-4">
                <i class="bi bi-bag-check me-1"></i> Record Distribution
            </button>
            <a href="${pageContext.request.contextPath}/distribution" class="btn btn-outline-secondary px-4">Cancel</a>
        </div>
    </form>
</div>

<!-- Entitlement data (injected for JS) -->
<script>
// Category entitlements (kg per member per month) — mirrors entitlement_rules table defaults
const ENTITLEMENTS = {
    APL: { Rice: 3.0, Wheat: 2.0, Sugar: 0.5, Kerosene: 0.5, Dal: 0.5 },
    BPL: { Rice: 5.0, Wheat: 4.0, Sugar: 1.0, Kerosene: 1.0, Dal: 1.0 },
    AAY: { Rice: 17.5, Wheat: 17.5, Sugar: 1.0, Kerosene: 2.0, Dal: 1.5 }
};

let selectedCategory = '';
let selectedMembers = 0;
let selectedCommodity = '';

function updateEntitlement() {
    const benSel = document.getElementById('beneficiary_select');
    const comSel = document.getElementById('commodity_select');
    const hint   = document.getElementById('entitlement_hint');
    const autoBt = document.getElementById('auto_fill_btn');
    const info   = document.getElementById('beneficiary_info');

    if (benSel.value) {
        const opt = benSel.options[benSel.selectedIndex];
        selectedCategory = opt.dataset.category;
        selectedMembers  = parseInt(opt.dataset.members);
        info.textContent = `Category: ${selectedCategory} | Family Size: ${selectedMembers} members`;
    } else {
        selectedCategory = ''; selectedMembers = 0; info.textContent = '';
    }

    if (comSel.value) {
        const cOpt = comSel.options[comSel.selectedIndex];
        selectedCommodity = cOpt.text.split(' (')[0].trim();
    } else {
        selectedCommodity = '';
    }

    if (selectedCategory && selectedCommodity) {
        const rule = ENTITLEMENTS[selectedCategory] ? ENTITLEMENTS[selectedCategory][selectedCommodity] : null;
        if (rule != null) {
            const total = (rule * selectedMembers).toFixed(2);
            hint.textContent = `Entitlement: ${rule} kg/member × ${selectedMembers} members = ${total} kg`;
            autoBt.style.display = 'inline-block';
            autoBt.dataset.qty = total;
        } else {
            hint.textContent = '';
            autoBt.style.display = 'none';
        }
    } else {
        hint.textContent = '';
        autoBt.style.display = 'none';
    }
}

function autoFillQuantity() {
    const qty = document.getElementById('auto_fill_btn').dataset.qty;
    if (qty) document.getElementById('qty_input').value = qty;
}
</script>

<jsp:include page="footer.jsp"/>
