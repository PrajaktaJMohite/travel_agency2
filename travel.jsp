<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Travel Agency Website</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }

        body { background: #f4f4f4; }

        header {
            background: #0d6efd;
            padding: 20px;
            color: white;
            text-align: center;
            font-size: 28px;
            font-weight: bold;
        }

        nav {
            background: #003f88;
            padding: 10px 0;
            text-align: center;
        }
        nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
            font-size: 18px;
        }
        nav a:hover { color: #ffd60a; }

        .hero {
            background: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format') no-repeat center/cover;
            height: 60vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            text-shadow: 2px 2px 10px black;
            font-size: 40px;
        }

        .section {
            padding: 40px;
            text-align: center;
        }

        .destinations {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .card:hover { transform: scale(1.05); }

        .card img { width: 100%; height: 180px; object-fit: cover; }

        .card h3 { padding: 15px; font-size: 20px; }

        .btn {
            background: #0d6efd;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            margin-bottom: 20px;
            cursor: pointer;
        }

        .btn:hover { background: #003f88; }

        footer {
            background: #003f88;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <header>Dream Travels – Explore the World</header>

    <nav>
        <a href="#home">Home</a>
        <a href="#destinations">Destinations</a>
        <a href="#book">Book Trip</a>
        <a href="#contact">Contact</a>
    </nav>

    <div class="hero" id="home">Your Journey Begins Here</div>

    <section class="section" id="destinations">
        <h2>Popular Destinations</h2>
        <div class="destinations">
            <div class="card">
                <img src="https://images.unsplash.com/photo-1508057198894-247b23fe5ade?auto=format" alt="Paris" />
                <h3>Paris, France</h3>
            </div>
            <div class="card">
                <img src="https://images.unsplash.com/photo-1558981403-c2b2356b21d5?auto=format" alt="Japan" />
                <h3>Kyoto, Japan</h3>
            </div>
            <div class="card">
                <img src="https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format" alt="Swiss Alps" />
                <h3>Swiss Alps</h3>
            </div>
        </div>
    </section>

    <section class="section" id="book">
        <h2>Book Your Trip</h2>
        <button class="btn" onclick="bookNow()">Click to Book</button>
        <p id="msg" style="margin-top:20px; font-size:18px; color:green;"></p>
    </section>

    <section class="section" id="contact">
        <h2>Contact Us</h2>
        <p>Email: info@dreamtravels.com</p>
        <p>Phone: +91 9876543210</p>
    </section>

    <footer>© 2025 Dream Travels. All rights reserved.</footer>

    <script>
        function bookNow() {
            document.getElementById('msg').innerText = "Booking Successful! We will contact you soon.";
        }
    </script>
</body>
<!-- Responsive Navigation + Added Pages + Booking Form + Animations -->

<!-- NEW SECTIONS ADDED BELOW -->

<section class="section" id="packages">
    <h2>Holiday Packages</h2>
    <div class="destinations">
        <div class="card">
            <img src="https://images.unsplash.com/photo-1483683804023-6ccdb62f86ef?auto=format" />
            <h3>Romantic Europe Tour</h3>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format" />
            <h3>Adventure Thailand Trip</h3>
        </div>
        <div class="card">
            <img src="https://images.unsplash.com/photo-1493558103817-58b2924bce98?auto=format" />
            <h3>Dubai Luxury Experience</h3>
        </div>
    </div>
</section>

<section class="section" id="booking-form">
    <h2>Complete Booking Form</h2>
    <form id="fullForm" style="max-width:500px; margin:auto; text-align:left; background:white; padding:20px; border-radius:10px; box-shadow:0 4px 10px rgba(0,0,0,0.1);">
        <label>Name:</label>
        <input type="text" id="name" style="width:100%; padding:10px; margin:10px 0;" />

        <label>Email:</label>
        <input type="email" id="email" style="width:100%; padding:10px; margin:10px 0;" />

        <label>Select Destination:</label>
        <select id="destination" style="width:100%; padding:10px; margin:10px 0;">
            <option>Paris</option>
            <option>Kyoto</option>
            <option>Swiss Alps</option>
            <option>Bali</option>
        </select>

        <label>Date of Travel:</label>
        <input type="date" id="date" style="width:100%; padding:10px; margin:10px 0;" />

        <button type="button" class="btn" onclick="submitFullForm()">Submit Booking</button>
        <p id="fullMsg" style="margin-top:15px; color:green;"></p>
    </form>
</section>

<script>
function submitFullForm() {
    let name = document.getElementById('name').value;
    let email = document.getElementById('email').value;
    let destination = document.getElementById('destination').value;
    let date = document.getElementById('date').value;

    if (!name || !email || !destination || !date) {
        document.getElementById('fullMsg').innerText = "Please fill all fields.";
        return;
    }

    document.getElementById('fullMsg').innerText = `Thank you, ${name}! Your trip to ${destination} on ${date} is booked.`;
}
</script>

</html>
