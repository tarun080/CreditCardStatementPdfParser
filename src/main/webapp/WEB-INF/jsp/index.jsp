<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Credit Card Statement Parser</title>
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

        .app-container {
            display: flex;
            width: 100%;
            max-width: 1100px;
            min-height: 700px;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
            overflow: hidden;
        }

        .info-panel {
            flex: 1;
            padding: 60px 40px;
            background: #0d47a1; /* Deep blue */
            color: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .info-panel h1 {
            font-size: 2.5em;
            line-height: 1.2;
        }

        .info-panel .subtitle {
            font-size: 1.1em;
            opacity: 0.8;
            margin-top: 15px;
        }

        .supported-banks h3 {
            font-size: 1.1em;
            margin-bottom: 15px;
            border-top: 1px solid rgba(255, 255, 255, 0.3);
            padding-top: 20px;
        }

        .bank-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .bank-tag {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: #ffffff;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.9em;
        }

        .form-panel {
            flex: 1.5;
            padding: 60px 70px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-panel h2 {
            font-size: 1.8em;
            color: #333;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
        }

        input[type="file"],
        input[type="password"] {
            width: 100%;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background: #f9f9f9;
            font-size: 1em;
            transition: all 0.3s ease;
        }

        input[type="password"]::placeholder {
            color: #aaa;
        }

        input[type="file"] {
            padding: 10px;
            cursor: pointer;
        }

        input[type="file"]::-webkit-file-upload-button {
            background: #0d47a1;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            margin-right: 10px;
            transition: background 0.3s ease;
        }

        input[type="file"]::-webkit-file-upload-button:hover {
            background: #1565c0;
        }

        input[type="file"]:hover,
        input[type="password"]:focus {
            outline: none;
            border-color: #0d47a1;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(13, 71, 161, 0.1);
        }

        .upload-btn {
            width: 100%;
            padding: 16px;
            background: #1e88e5; /* Brighter blue for action */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .upload-btn:hover {
            background: #1565c0;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(30, 136, 229, 0.2);
        }

        .error {
            background: #ffebee;
            color: #c62828;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            border-left: 4px solid #c62828;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .app-container {
                flex-direction: column;
                min-height: 0;
            }
            .form-panel {
                padding: 40px;
            }
            .info-panel {
                padding: 40px;
            }
        }
    </style>
</head>
<body>
<div class="app-container">

    <div class="info-panel">
        <div>
            <h1>Statement Parser Pro</h1>
            <p class="subtitle">Securely extract and organize your credit card statement data in seconds.</p>
        </div>

        <div class="supported-banks">
            <h3>Supported Credit Card Issuers:</h3>
            <div class="bank-list">
                <span class="bank-tag">Bank of Baroda</span>
                <span class="bank-tag">HDFC</span>
                <span class="bank-tag">ICICI</span>
                <span class="bank-tag">SBI</span>
                <span class="bank-tag">Axis Bank</span>
            </div>
        </div>
    </div>

    <div class="form-panel">
        <h2>Upload Your Statement</h2>

        <c:if test="${not empty error}">
            <div class="error">
                <strong>Error:</strong> ${error}
            </div>
        </c:if>

        <form action="upload" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label for="file">Select PDF Statement:</label>
                <input type="file" id="file" name="file" accept=".pdf" required>
            </div>

            <div class="form-group">
                <label for="password">PDF Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter PDF password (required)" required>
                <small style="color: #666; font-size: 0.85em; display: block; margin-top: 5px;">
                    This is required to unlock and read the statement.
                </small>
            </div>

            <button type="submit" class="upload-btn">📤 Upload & Parse</button>
        </form>
    </div>

</div>
</body>
</html>