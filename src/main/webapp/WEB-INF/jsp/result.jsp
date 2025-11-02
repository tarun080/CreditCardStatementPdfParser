<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Statement Parse Results</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background: #f4f7f6;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .results-container {
            display: flex;
            width: 100%;
            max-width: 1100px;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
            overflow: hidden;
        }

        .summary-panel {
            flex: 1;
            padding: 50px 40px;
            background: #f9f9f9;
            border-right: 1px solid #e0e0e0;
        }

        .summary-panel h1 {
            color: #0d47a1;
            font-size: 1.8em;
            margin-bottom: 10px;
        }

        .summary-panel .file-name {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 30px;
            word-break: break-all;
        }

        .summary-card {
            margin-bottom: 25px;
        }

        .summary-label {
            font-size: 0.9em;
            color: #555;
            margin-bottom: 5px;
            font-weight: 600;
        }

        .summary-value {
            font-size: 2.2em;
            font-weight: 700;
            color: #d32f2f; /* Red for balance */
        }

        .summary-value.provider {
            color: #0d47a1; /* Blue for provider */
            font-size: 1.8em;
        }

        .summary-value.date {
            color: #333;
            font-size: 1.5em;
        }

        .actions {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }

        .btn {
            display: inline-block;
            width: 100%;
            text-align: center;
            padding: 15px;
            background: #1e88e5;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background: #1565c0;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(30, 136, 229, 0.2);
        }

        .details-panel {
            flex: 1.5;
            padding: 50px 60px;
        }

        .details-panel h2 {
            font-size: 1.8em;
            color: #333;
            margin-bottom: 30px;
            border-bottom: 2px solid #1e88e5;
            padding-bottom: 10px;
        }

        .details-list {
            list-style: none;
        }

        .detail-item {
            display: flex;
            justify-content: space-between;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .detail-item:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-size: 1em;
            color: #555;
            font-weight: 600;
        }

        .detail-value {
            font-size: 1em;
            color: #111;
            font-weight: 500;
            text-align: right;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .results-container {
                flex-direction: column;
            }
            .summary-panel {
                border-right: none;
                border-bottom: 1px solid #e0e0e0;
            }
            .details-panel, .summary-panel {
                padding: 40px;
            }
        }
    </style>
</head>
<body>
<div class="results-container">

    <div class="summary-panel">
        <h1>Parse Complete!</h1>
        <p class="file-name">File: ${fileName}</p>

        <div class="summary-card">
            <div class="summary-label">Card Provider</div>
            <div class="summary-value provider">${statementData.cardProvider}</div>
        </div>

        <div class="summary-card">
            <div class="summary-label">Total Balance</div>
            <div class="summary-value">${statementData.totalBalance}</div>
        </div>

        <div class="summary-card">
            <div class="summary-label">Payment Due Date</div>
            <div class="summary-value date">${statementData.paymentDueDate}</div>
        </div>

        <div class="actions">
            <a href="${pageContext.request.contextPath}/" class="btn">
                📤 Parse Another Statement
            </a>
        </div>
    </div>

    <div class="details-panel">
        <h2>Full Details</h2>

        <ul class="details-list">
            <li class="detail-item">
                <span class="detail-label">💳 Card Last 4 Digits</span>
                <span class="detail-value">${statementData.cardLastFourDigits}</span>
            </li>
            <li class="detail-item">
                <span class="detail-label">🎴 Card Variant</span>
                <span class="detail-value">${statementData.cardVariant}</span>
            </li>
            <li class="detail-item">
                <span class="detail-label">📅 Billing Cycle</span>
                <span class="detail-value">${statementData.billingCycle}</span>
            </li>
            <li class="detail-item">
                <span class="detail-label">📆 Statement Period</span>
                <span class="detail-value">${statementData.statementPeriod}</span>
            </li>
            <li class="detail-item">
                <span class="detail-label">📊 Total Transactions</span>
                <span class="detail-value">${statementData.totalTransactions}</span>
            </li>
        </ul>
    </div>
</div>
</body>
</html>