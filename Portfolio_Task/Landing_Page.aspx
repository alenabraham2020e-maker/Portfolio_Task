<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landing_Page.aspx.cs" Inherits="Portfolio_Task.Landing_Page" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Portfolio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet" />
    <style>html { scroll-behavior: smooth; } section { padding: 90px 0; }</style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
            <div class="container">
                <a class="navbar-brand" href="#home">MyPortfolio</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="menu">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="#about">About</a></li>
                        <li class="nav-item"><a class="nav-link" href="#services">Services</a></li>
                        <li class="nav-item"><a class="nav-link" href="#portfolio">Portfolio</a></li>
                        <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <section id="home" class="bg-dark text-white text-center d-flex align-items-center" style="min-height:100vh;">
            <div class="container" data-aos="fade-up">
                <h1 class="display-3">We Build Modern Web Experiences</h1>
                <p class="lead">Web developer building clean, modern websites.</p>
                <a href="#portfolio" class="btn btn-primary btn-lg">View My Work</a>
            </div>
        </section>

        <section id="about">
            <div class="container" data-aos="fade-up">
                <h2>About</h2>
                <p class="lead">I am a web developer who builds clean, responsive websites and web applications using ASP.NET and C#.</p>
            </div>
        </section>

        <section id="services" class="bg-light">
            <div class="container" data-aos="fade-up">
                <h2>Services</h2>
                <div class="row mt-4">
                    <div class="col-md-4"><h5>Web Development</h5><p>Responsive websites built with ASP.NET.</p></div>
                    <div class="col-md-4"><h5>Database Design</h5><p>SQL Server databases for your applications.</p></div>
                    <div class="col-md-4"><h5>Admin Panels</h5><p>Easy dashboards to manage your content.</p></div>
                </div>
            </div>
        </section>

        <section id="portfolio">
            <div class="container" data-aos="fade-up">
                <h2>Portfolio</h2>
                <div class="row mt-4">
                    <asp:Repeater ID="rptProjects" runat="server">
                        <ItemTemplate>
                            <div class="col-md-4 mb-4">
                                <div class="card h-100">
                                    <img src='<%# Eval("Image_Path") %>' class="card-img-top" />
                                    <div class="card-body">
                                        <h5 class="card-title"><%# Eval("Title") %></h5>
                                        <p class="text-muted"><%# Eval("Category") %></p>
                                        <a href='Project_Detail_Page.aspx?id=<%# Eval("Project_ID") %>' class="btn btn-primary">View Details</a>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <section id="contact" class="bg-light">
            <div class="container" data-aos="fade-up">
                <h2>Contact</h2>
                <p>Email: alenabrahan2020e@gmail.com</p>
                <p>Phone: +91 6235500231</p>
            </div>
        </section>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>AOS.init({ duration: 800, once: true });</script>
</body>
</html>