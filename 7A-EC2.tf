# =============================================
# EC2 Instance - Web Server (Final Beautiful Version)
# =============================================

# Get the latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_instance" "web_server" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public-eu-central-1a.id
  vpc_security_group_ids      = [aws_security_group.web_server.id]
  associate_public_ip_address = true

  # Full beautiful website embedded directly (most reliable method)
  user_data = <<-EOT
    #!/bin/bash
    echo "=== EC2 Startup Script Started at $(date) ===" > /var/log/startup.log
    sleep 40

    dnf update -y >> /var/log/startup.log 2>&1
    dnf install -y httpd >> /var/log/startup.log 2>&1

    systemctl enable httpd >> /var/log/startup.log 2>&1
    systemctl start httpd >> /var/log/startup.log 2>&1

    cat > /var/www/html/index.html << 'HTML'
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Bilal's Website</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: #333;
                margin: 0;
                padding: 0;
                line-height: 1.6;
            }
            .container {
                max-width: 900px;
                margin: 40px auto;
                background: rgba(255,255,255,0.95);
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.3);
                overflow: hidden;
            }
            header {
                background: #2c3e50;
                color: white;
                text-align: center;
                padding: 60px 20px;
            }
            header h1 {
                margin: 0;
                font-size: 3rem;
            }
            .hero-image {
                text-align: center;
                margin: 20px 0;
            }
            .hero-image img {
                max-width: 280px;
                border-radius: 50%;
                border: 8px solid #fff;
                box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            }
            section {
                padding: 40px 50px;
            }
            h2 {
                color: #2c3e50;
                border-bottom: 3px solid #667eea;
                padding-bottom: 10px;
            }
            footer {
                background: #2c3e50;
                color: white;
                text-align: center;
                padding: 30px;
                font-size: 0.9rem;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <header>
                <h1>Bilal</h1>
                <p>Junior Systems Administrator • Linux & Cloud Enthusiast</p>
            </header>

            <div class="hero-image">
                <img src="https://picsum.photos/id/1015/600/400" alt="Mountain Landscape">
            </div>

            <section>
                <h2>About Me</h2>
                <p>Hi! I'm Bilal, a passionate junior systems administrator learning automation, Linux, and cloud infrastructure. This website was automatically deployed using a Bash startup script on an EC2 instance — no manual configuration needed!</p>
            </section>

            <section>
                <h2>Project Description</h2>
                <p>This lab demonstrates Linux automation with EC2 User Data. The startup script installs Apache, creates this beautiful HTML page, and makes the site publicly accessible over HTTP. All configuration happens automatically when the instance launches.</p>
            </section>

            <section>
                <h2>Contact</h2>
                <p>📧 Email: marquisbilal@gmail.com<br>
                   🔗 GitHub: github.com/AlgoStorm<br>
                   📍 Location: Colorado Springs, USA</p>
            </section>

            <footer>
                <p>© $(date +%Y) • Automatically deployed via EC2 User Data • Powered by Bash + Apache</p>
            </footer>
        </div>
    </body>
    </html>
    HTML

    chmod -R 755 /var/www/html
    chown -R apache:apache /var/www/html 2>/dev/null || true

    echo "=== Startup Script Finished Successfully at $(date) ===" >> /var/log/startup.log
  EOT

  tags = {
    Name      = "Lord-Revan-ec2"
    ManagedBy = "Terraform"
  }
}