<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>New User</title>

  <style>
  @import url(https://fonts.googleapis.com/css?family=Roboto:400,300,500,700);

  /* --- Modern Dark Theme Palette --- */
  :root {
    --bg-primary: #1a1d21;
    --bg-secondary: #21252b;
    --bg-tertiary: #383d46;
    --text-primary: #f0f0f0;
    --text-secondary: #a0a0a0;
    --accent: #00b5ad;
    --accent-hover: #00dfd5;
    --border-color: #4a4a4a;
    --shadow-color: rgba(0, 0, 0, 0.5);
    --accent-shadow: rgba(0, 181, 173, 0.3);
    --radius-sm: 4px;
    --radius-md: 8px;
    --accent-gradient: linear-gradient(90deg, #00b5ad, #00dfd5);
  }

  /* --- Global Styles --- */
  html {
    box-sizing: border-box;
  }
  *,
  *:before,
  *:after {
    box-sizing: inherit;
  }

  html,
  body {
    height: 100%;
  }

  body {
    background: var(--bg-primary);
    color: var(--text-primary);
    font-family: "Roboto", sans-serif;
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
    margin: 0;
    padding: 0; /* Reset padding, will be page-specific */
    box-sizing: border-box;
  }

  h1 {
    font-weight: 300;
    text-align: center;
    margin-top: 0;
    margin-bottom: 2rem;
    color: var(--text-primary);
    user-select: none;
  }

  button {
    font-family: "Roboto", sans-serif;
    text-transform: uppercase;
    font-weight: 700;
    outline: 0;
    background: var(--accent-gradient);
    border: 0;
    border-radius: var(--radius-sm);
    padding: 15px;
    color: #ffffff;
    font-size: 14px;
    transition: all 0.3s ease;
    cursor: pointer;
    box-shadow: 0 6px 20px rgba(0, 223, 213, 0.5);
  }
  button:hover {
    background: linear-gradient(90deg, #00dfd5, #00b5ad);
    box-shadow: 0 2px 8px var(--shadow-color);
    transform: translateY(-2px);
  }
  button:active {
    transform: translateY(0);
    box-shadow: 0 1px 4px var(--shadow-color);
  }

  /* =================================== */
  /* === STYLES FOR INDEX.JSP (MAP) === */
  /* =================================== */

  body.page-index {
    display: grid;
    grid-template-columns: 380px 1fr; /* Sidebar card and map area */
    height: 100vh;
    overflow: hidden; /* Prevent body scroll */
  }

  /* --- Interactive Card (Left Column) --- */
  .interactive-card {
    background: var(--bg-secondary);
    padding: 2.5rem;
    height: 100vh;
    overflow-y: auto;
    box-shadow: 0 0 40px var(--shadow-color);
    z-index: 10;
    box-sizing: border-box;
  }

  /* --- Map Area (Right Column) --- */
  .page-index .ag-canvas {
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    width: 100%;
    height: 100vh;
    padding: 2rem;
    opacity: 1;
    transition: opacity 0.5s;
    z-index: 1;
    margin-top: 0; /* Removed old margin */
    box-sizing: border-box;
  }
  .page-index .ag-canvas_svg {
    display: block;
    width: 100%;
    height: 100%;
    max-height: 100%;
    margin-left: 0; /* Removed old margin */
  }
  .page-index .ag-canvas_svg path {
    fill: var(--bg-tertiary);
    fill-opacity: 1;
    stroke: var(--bg-primary);
    stroke-opacity: 1;
    stroke-width: 0.5;
    transition: all 0.3s ease;
  }
  .page-index .ag-canvas_svg path:hover {
    fill: var(--accent);
    fill-opacity: 0.8;
  }

  @media screen and (max-width: 900px) {
    /* Stack layout on smaller screens */
    body.page-index {
      grid-template-columns: 1fr;
      height: auto;
      overflow-y: auto;
    }
    .interactive-card {
      height: auto;
      box-shadow: 0 10px 30px var(--shadow-color);
    }
    .page-index .ag-canvas {
      height: 60vh; /* Give map a fixed height */
      min-height: 400px;
      padding: 1rem;
    }
  }

  /* --- User Selection Tabs --- */
  .page-index .tab-view {
    margin: 0 0 2rem 0;
    padding: 0;
    border: 0;
    outline: none;
    font-size: 0;
    text-align: left;
    display: flex;
    flex-wrap: wrap; /* Allow buttons to wrap */
    gap: 8px; /* Spacing between buttons */
  }
  .page-index .tab-view > input {
    position: absolute;
    display: none;
  }
  .page-index .tab-view > label {
    position: relative;
    display: inline-block;
    margin: 0; /* Use gap instead */
    padding: 10px 18px;
    border: 0;
    outline: none;
    cursor: pointer;
    transition: all 0.2s ease-out;
    color: var(--text-primary);
    font-size: 14px;
    font-weight: 500;
    line-height: 1.5;
    border-radius: var(--radius-md);
    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.4);
    text-shadow: 0 1px 1px rgba(0, 0, 0, 0.3);
    user-select: none;
  }
  .page-index .tab-view > label:hover {
    color: var(--text-primary);
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.6);
    filter: brightness(1.15);
  }
  .page-index .tab-view > label[for="tab"] {
    background-color: var(--bg-tertiary) !important;
    border: 1px dashed var(--accent);
    box-shadow: none;
  }
  .page-index .tab-view > label[for="tab"]:hover {
    background-color: var(--accent) !important;
    color: #fff;
    border-style: solid;
  }
  .page-index .tab-view > input:checked + label {
    cursor: default;
    box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.5),
      0 0 0 3px var(--bg-primary), 0 0 0 5px var(--accent-hover);
    filter: brightness(1.1);
    transform: translateY(0);
  }

  /* --- Add Country Form --- */
  .page-index .add-country-form {
    display: flex;
    margin-top: 2rem;
    margin-bottom: 2rem;
    background: transparent;
    padding: 0;
    box-shadow: none;
    max-width: 100%;
  }
  .page-index .add-country-form input[type="text"] {
    flex-grow: 1;
    margin: 0;
    border-radius: var(--radius-md) 0 0 var(--radius-md);
    border: 1px solid var(--border-color);
    border-right: 0;
    padding: 15px;
    background: var(--bg-primary); /* Darker input */
  }
  .page-index .add-country-form input[type="text"]:focus {
    background: var(--bg-primary);
    border-color: var(--accent);
    box-shadow: inset 0 0 8px -2px var(--accent);
  }
  .page-index .add-country-form button {
    margin: 0;
    border-radius: 0 var(--radius-md) var(--radius-md) 0;
    box-shadow: 0 4px 15px var(--shadow-color);
  }

  /* --- Total Count --- */
  .page-index .total-count {
    font-family: "Roboto", sans-serif;
    color: var(--text-secondary);
    position: relative; /* No longer absolute */
    padding: 0;
    font-size: 1.5rem;
    font-weight: 300;
    text-align: center;
    margin-top: 2rem;
  }

  /* =================================== */
  /* === STYLES FOR NEW.JSP (FORM) === */
  /* =================================== */

  body.page-new {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: 100vh;
    padding: 2rem;
    box-sizing: border-box;
  }

  /* --- New User Form Card --- */
  .page-new form {
    background: var(--bg-secondary);
    padding: 2rem 2.5rem;
    border-radius: var(--radius-md);
    box-shadow: 0 12px 40px var(--accent-shadow);
    width: 100%;
    max-width: 450px;
    transition: box-shadow 0.3s ease;
    box-sizing: border-box;
  }
  .page-new form:hover {
    box-shadow: 0 12px 45px rgba(0, 223, 213, 0.4);
  }

  /* --- New User Typography --- */
  .page-new p {
    font-weight: 500;
    color: var(--text-secondary);
    margin-top: 1.5rem;
    margin-bottom: 0.75rem;
    user-select: none;
  }

  /* --- New User Form Elements --- */
  .page-new input[type="text"] {
    font-family: "Roboto", sans-serif;
    outline: 0;
    background: var(--bg-tertiary);
    color: var(--text-primary);
    width: 100%;
    border: 1px solid var(--bg-tertiary);
    border-radius: var(--radius-sm);
    margin: 0 0 15px;
    padding: 18px 22px;
    font-size: 16px;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
    box-sizing: border-box;
  }
  .page-new input[type="text"]:focus {
    background: var(--bg-tertiary);
    border-color: var(--accent);
    box-shadow: 0 0 10px -2px var(--accent);
  }

  .page-new button {
    width: 100%;
    margin-top: 1.5rem;
  }

  /* --- Radio Button Styles --- */
  .page-new input[type="radio"] {
    display: none;
  }
  .page-new label {
    display: inline-block;
    width: 25px;
    height: 25px;
    margin-right: 10px;
    cursor: pointer;
    user-select: none;
  }
  .page-new label span {
    display: block;
    width: 100%;
    height: 100%;
    border-radius: 50%;
    border: 2px solid transparent;
    transition: all 0.3s ease-in-out;
  }

  /* Hover States (with grow and glow) */
  .page-new label:hover span {
    transform: scale(1.3);
  }
  .page-new label:hover span.red {
    box-shadow: 0 0 14px #db2828;
  }
  .page-new label:hover span.orange {
    box-shadow: 0 0 14px #f2711c;
  }
  .page-new label:hover span.yellow {
    box-shadow: 0 0 14px #fbbd08;
  }
  .page-new label:hover span.olive {
    box-shadow: 0 0 14px #b5cc18;
  }
  .page-new label:hover span.green {
    box-shadow: 0 0 14px #21ba45;
  }
  .page-new label:hover span.teal {
    box-shadow: 0 0 14px #00b5ad;
  }
  .page-new label:hover span.blue {
    box-shadow: 0 0 14px #2185d0;
  }
  .page-new label:hover span.violet {
    box-shadow: 0 0 14px #6435c9;
  }
  .page-new label:hover span.purple {
    box-shadow: 0 0 14px #a333c8;
  }
  .page-new label:hover span.pink {
    box-shadow: 0 0 14px #e03997;
  }

  /* Checked States (grow, border, strong glow) */
  .page-new input[type="radio"]:checked + label span {
    transform: scale(1.2);
    border: 3px solid #fff; /* Thicker border */
  }
  .page-new input[type="radio"]:checked + label .red {
    box-shadow: 0 0 18px 4px #db2828;
  }
  .page-new input[type="radio"]:checked + label .orange {
    box-shadow: 0 0 18px 4px #f2711c;
  }
  .page-new input[type="radio"]:checked + label .yellow {
    box-shadow: 0 0 18px 4px #fbbd08;
  }
  .page-new input[type="radio"]:checked + label .olive {
    box-shadow: 0 0 18px 4px #b5cc18;
  }
  .page-new input[type="radio"]:checked + label .green {
    box-shadow: 0 0 18px 4px #21ba45;
  }
  .page-new input[type="radio"]:checked + label .teal {
    box-shadow: 0 0 18px 4px #00b5ad;
  }
  .page-new input[type="radio"]:checked + label .blue {
    box-shadow: 0 0 18px 4px #2185d0;
  }
  .page-new input[type="radio"]:checked + label .violet {
    box-shadow: 0 0 18px 4px #6435c9;
  }
  .page-new input[type="radio"]:checked + label .purple {
    box-shadow: 0 0 18px 4px #a333c8;
  }
  .page-new input[type="radio"]:checked + label .pink {
    box-shadow: 0 0 18px 4px #e03997;
  }

  /* Background colors for color dots */
  .page-new label span.red {
    background: #db2828;
  }
  .page-new label span.orange {
    background: #f2711c;
  }
  .page-new label span.yellow {
    background: #fbbd08;
  }
  .page-new label span.olive {
    background: #b5cc18;
  }
  .page-new label span.green {
    background: #21ba45;
  }
  .page-new label span.teal {
    background: #00b5ad;
  }
  .page-new label span.blue {
    background: #2185d0;
  }
  .page-new label span.violet {
    background: #6435c9;
  }
  .page-new label span.purple {
    background: #a333c8;
  }
  .page-new label span.pink {
    background: #e03997;
  }

  .page-new .spacer {
    margin-bottom: 20px;
  }
  </style>

</head>

<body class="page-new">
  <h1>Add a Family Member</h1>

  <c:url var="formActionUrl" value="/new" />
  <form action="${formActionUrl}" method="post">
    <p>What's your name?</p>
    <input type="text" name="name">

    <p>Pick a color:</p>
    <input type="radio" name="color" id="red" value="red" />
    <label for="red"><span class="red"></span></label>

    <input type="radio" name="color" id="green" value="green" />
    <label for="green"><span class="green"></span></label>

    <input type="radio" name="color" id="yellow" value="yellow" />
    <label for="yellow"><span class="yellow"></span></label>

    <input type="radio" name="color" id="olive" value="olive" />
    <label for="olive"><span class="olive"></span></label>

    <input type="radio" name="color" id="orange" value="orange" />
    <label for="orange"><span class="orange"></span></label>

    <input type="radio" name="color" id="teal" value="indigo" />
    <label for="teal"><span class="teal"></span></label>

    <input type="radio" name="color" id="blue" value="blue" />
    <label for="blue"><span class="blue"></span></label>

    <input type="radio" name="color" id="violet" value="violet" />
    <label for="violet"><span class="violet"></span></label>

    <input type="radio" name="color" id="purple" value="purple" />
    <label for="purple"><span class="purple"></span></label>

    <input type="radio" name="color" id="pink" value="pink" />
    <label for="pink"><span class="pink"></span></label>
    <div class="spacer"></div>
    <button type="submit">Add</button>
  </form>
</body>

</html>