<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RationTrack – ${param.pageTitle}</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --sidebar-width: 240px;
            --primary: #1a6b3c;
            --primary-light: #2d8f56;
            --accent: #f0a500;
            --bg-light: #f4f6f9;
        }
        body { background: var(--bg-light); font-family: 'Segoe UI', sans-serif; }

        /* Sidebar */
        .sidebar {
            width: var(--sidebar-width);
            min-height: 100vh;
            background: var(--primary);
            position: fixed;
            top: 0; left: 0;
            z-index: 1000;
            display: flex;
            flex-direction: column;
            box-shadow: 2px 0 8px rgba(0,0,0,0.15);
        }
        .sidebar-brand {
            padding: 1.2rem 1rem;
            background: rgba(0,0,0,0.15);
            color: #fff;
            font-size: 1.1rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .sidebar-brand .brand-icon {
            background: var(--accent);
            width: 34px; height: 34px;
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.1rem;
        }
        .sidebar-nav { padding: 1rem 0; flex: 1; }
        .sidebar-nav a {
            display: flex; align-items: center; gap: 0.7rem;
            padding: 0.7rem 1.2rem;
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            font-size: 0.92rem;
            transition: all 0.2s;
            border-left: 3px solid transparent;
        }
        .sidebar-nav a:hover, .sidebar-nav a.active {
            background: rgba(255,255,255,0.12);
            color: #fff;
            border-left-color: var(--accent);
        }
        .sidebar-nav a i { font-size: 1.1rem; width: 20px; }
        .sidebar-section {
            padding: 0.4rem 1.2rem;
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: rgba(255,255,255,0.4);
            margin-top: 0.5rem;
        }
        .sidebar-footer {
            padding: 1rem;
            border-top: 1px solid rgba(255,255,255,0.1);
        }
        .sidebar-footer .user-info {
            color: rgba(255,255,255,0.7);
            font-size: 0.82rem;
        }

        /* Main content */
        .main-content {
            margin-left: var(--sidebar-width);
            min-height: 100vh;
        }
        .topbar {
            background: #fff;
            padding: 0.75rem 1.5rem;
            border-bottom: 1px solid #e0e0e0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 1px 4px rgba(0,0,0,0.05);
        }
        .page-content { padding: 1.5rem; }

        /* Cards */
        .stat-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        .stat-card .icon-box {
            width: 50px; height: 50px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.4rem;
        }

        /* Tables */
        .table-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .table thead th {
            background: #f8f9fa;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #6c757d;
            border-bottom: 2px solid #dee2e6;
        }
        .badge-apl { background: #e3f2fd; color: #1565c0; }
        .badge-bpl { background: #fff3e0; color: #e65100; }
        .badge-aay { background: #fce4ec; color: #c62828; }

        /* Forms */
        .form-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            padding: 2rem;
        }

        .btn-primary { background: var(--primary); border-color: var(--primary); }
        .btn-primary:hover { background: var(--primary-light); border-color: var(--primary-light); }

        .low-stock { background: #fff8e1 !important; }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <a href="${pageContext.request.contextPath}/dashboard" class="sidebar-brand">
        <div class="brand-icon">🌾</div>
        RationTrack
    </a>
    <nav class="sidebar-nav">
        <div class="sidebar-section">Main</div>
        <a href="${pageContext.request.contextPath}/dashboard" class="${param.active == 'dashboard' ? 'active' : ''}">
            <i class="bi bi-speedometer2"></i> Dashboard
        </a>

        <div class="sidebar-section">Operations</div>
        <a href="${pageContext.request.contextPath}/beneficiaries" class="${param.active == 'beneficiaries' ? 'active' : ''}">
            <i class="bi bi-people-fill"></i> Beneficiaries
        </a>
        <a href="${pageContext.request.contextPath}/stock" class="${param.active == 'stock' ? 'active' : ''}">
            <i class="bi bi-box-seam-fill"></i> Stock Inventory
        </a>
        <a href="${pageContext.request.contextPath}/distribution" class="${param.active == 'distribution' ? 'active' : ''}">
            <i class="bi bi-bag-check-fill"></i> Distribution
        </a>
        <a href="${pageContext.request.contextPath}/distribution?action=pending" class="${param.active == 'pending' ? 'active' : ''}">
            <i class="bi bi-hourglass-split"></i> Pending Collection
        </a>
    </nav>
    <div class="sidebar-footer">
        <div class="user-info mb-2">
            <i class="bi bi-person-circle"></i>
            <span>${sessionScope.adminName}</span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-outline-light w-100">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>
</div>

<!-- Main -->
<div class="main-content">
    <div class="topbar">
        <h6 class="mb-0 fw-semibold text-muted">${param.pageTitle}</h6>
        <small class="text-muted"><i class="bi bi-calendar3"></i> <%= new java.util.Date().toString().substring(0,10) %></small>
    </div>
    <div class="page-content">
