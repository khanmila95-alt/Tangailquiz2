<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quiz Result</title>

    <link rel="stylesheet" href="style.css">

    <style>

        .result-title {
            text-align: center;
            margin-bottom: 25px;
        }

        .result-title h1 {
            color: #4a6cf7;
            margin-bottom: 8px;
        }

        .result-title p {
            font-size: 18px;
            color: #555;
        }


        /* ===== Score Card ===== */

        .score-card {
            text-align: center;
            background: #f7f8ff;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid #e4e7f5;
        }

        .score-card h2 {
            margin: 0;
            font-size: 32px;
            color: #4a6cf7;
        }

        .percentage {
            font-size: 26px;
            font-weight: bold;
            color: #2196F3;
            margin-top: 12px;
        }

        .score-message {
            font-size: 20px;
            margin-top: 12px;
            font-weight: 600;
        }


        /* ===== Answer Review ===== */

        .answer-review {
            margin-top: 25px;
        }

        .review-item {
            background: #f7f8ff;
            padding: 18px;
            margin-bottom: 15px;
            border-radius: 10px;
            border: 1px solid #e4e7f5;
        }

        .review-item h3 {
            margin-top: 0;
            font-size: 18px;
        }

        .your-answer {
            margin: 8px 0;
        }

        .correct-answer {
            margin: 8px 0;
        }

        .correct {
            color: #2e8b57;
            font-weight: bold;
        }

        .wrong {
            color: #d9534f;
            font-weight: bold;
        }


        /* ===== Buttons ===== */

        .result-buttons {
            text-align: center;
            margin-top: 30px;
            margin-bottom: 20px;
        }

        .result-buttons a {
            text-decoration: none;
        }

        .result-buttons button {
            background-color: #4a6cf7;
            color: white;
            border: none;
            padding: 13px 28px;
            border-radius: 9px;
            cursor: pointer;
            font-size: 17px;
            margin: 5px;
        }

        .result-buttons button:hover {
            background-color: #3451c9;
        }

        .home-button {
            background-color: #777 !important;
        }

        .home-button:hover {
            background-color: #555 !important;
        }

    </style>
</head>


<body>

<div class="container">


<%
    int score = 0;

    String[] correctAnswers = {
        "Dhaka",
        "Tangail Saree",
        "Jamuna",
        "Mohera Zamindar Bari",
        "Tangail",
        "Porabari Chomchom",
        "Tangail",
        "Handloom",
        "Chomchom",
        "Bangladesh"
    };


    String[] questions = {
        "Tangail is located in which division?",
        "Which saree is famous in Tangail?",
        "Which river flows through Tangail?",
        "What is a famous historical place in Tangail?",
        "What is the main city of Tangail District?",
        "Which sweet is famous in Porabari?",
        "Tangail is famous for which type of saree industry?",
        "Which industry is famous in Tangail?",
        "Which sweet is associated with Porabari?",
        "Tangail is a district of which country?"
    };


    String[] userAnswers = new String[10];


    for (int i = 0; i < 10; i++) {

        userAnswers[i] =
            request.getParameter("q" + (i + 1));

        if (correctAnswers[i].equals(userAnswers[i])) {
            score++;
        }
    }


    // Calculate percentage
    double percentage = (score / 10.0) * 100;
%>


<!-- ===== Result Heading ===== -->

<div class="result-title">

    <h1>Quiz Completed!</h1>

    <p>
        Thank you for completing the Tangail District Quiz.
    </p>

</div>


<!-- ===== Score Card ===== -->

<div class="score-card">

    <h2>
        Your Score: <%= score %> / 10
    </h2>


    <div class="percentage">

        <%= String.format("%.0f", percentage) %>%

    </div>


    <%
        if (score == 10) {
    %>

        <div class="score-message">
            Excellent! Perfect Score! 🎉
        </div>

    <%
        } else if (score >= 8) {
    %>

        <div class="score-message">
            Great Job! 🌟
        </div>

    <%
        } else if (score >= 5) {
    %>

        <div class="score-message">
            Good Effort! Keep Learning! 📚
        </div>

    <%
        } else {
    %>

        <div class="score-message">
            Keep Practicing! 💪
        </div>

    <%
        }
    %>

</div>


<!-- ===== Answer Review ===== -->

<h2>Answer Review</h2>


<div class="answer-review">

<%
    for (int i = 0; i < 10; i++) {
%>

    <div class="review-item">

        <h3>
            <%= (i + 1) %>.
            <%= questions[i] %>
        </h3>


        <p class="your-answer">

            <strong>Your Answer:</strong>

            <%
                if (userAnswers[i] == null) {
            %>

                Not Answered

            <%
                } else {
            %>

                <%= userAnswers[i] %>

            <%
                }
            %>

        </p>


        <p class="correct-answer">

            <strong>Correct Answer:</strong>

            <%= correctAnswers[i] %>

        </p>


        <%
            if (correctAnswers[i].equals(userAnswers[i])) {
        %>

            <p class="correct">
                ✓ Correct
            </p>

        <%
            } else {
        %>

            <p class="wrong">
                ✗ Wrong
            </p>

        <%
            }
        %>

    </div>

<%
    }
%>

</div>


<!-- ===== Buttons ===== -->

<div class="result-buttons">

    <a href="quiz.jsp">

        <button type="button">
            Try Again
        </button>

    </a>


    <a href="index.jsp">

        <button
            type="button"
            class="home-button">

            Home

        </button>

    </a>

</div>


</div>

</body>
</html>