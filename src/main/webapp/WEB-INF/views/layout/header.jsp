<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blood Bank Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --sidebar-bg: #b71c1c;
            --sidebar-hover: #c62828;
            --sidebar-active: #7f0000;
        }
        body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; }
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(180deg, #b71c1c 0%, #7f0000 100%);
            color: white;
            position: sticky;
            top: 0;
        }
        .sidebar .brand {
            padding: 20px 16px 10px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
            margin-bottom: 10px;
        }
        .sidebar .nav-link {
            color: rgba(255,255,255,0.85);
            padding: 10px 16px;
            border-radius: 8px;
            margin: 2px 8px;
            transition: all 0.2s;
            font-size: 0.9rem;
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background: rgba(255,255,255,0.2);
            color: white;
        }
        .sidebar .nav-link i { margin-right: 8px; width: 18px; }
        .main-content { padding: 24px; }
        .card { border: none; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); }
        .card-header { border-radius: 12px 12px 0 0 !important; font-weight: 600; }
        .stat-card { border-radius: 12px; color: white; padding: 20px; }
        .stat-card .stat-icon { font-size: 2.5rem; opacity: 0.8; }
        .stat-card .stat-number { font-size: 2rem; font-weight: 700; }
        .badge-pill { border-radius: 50px; padding: 6px 14px; }
        .alert-container { position: fixed; top: 20px; right: 20px; z-index: 9999; min-width: 340px; }
        .table th { font-weight: 600; font-size: 0.85rem; text-transform: uppercase; letter-spacing: 0.5px; }
        .btn { border-radius: 8px; }
        .section-title { font-weight: 700; color: #333; margin-bottom: 20px; }
        .nav-section-label {
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: rgba(255,255,255,0.5);
            padding: 12px 24px 4px;
        }
    </style>
</head>
<body>
<div id="alert-container" class="alert-container"></div>
<div class="container-fluid">
    <div class="row">
