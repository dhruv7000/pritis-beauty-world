# Pritis Beauty World - E-Commerce Website

A modern, professional e-commerce website for Pritis Beauty World offering premium beauty services and products in India.

## Project Structure

```
beauty-parlour/
├── index.html              # Home page
├── pages/
│   ├── about.html          # About us page
│   ├── services.html       # Services listing page
│   ├── products.html       # Products listing page
│   ├── contact.html        # Contact us page
│   └── cart.html           # Shopping cart page
├── styles/
│   └── style.css           # Main stylesheet
├── scripts/
│   └── main.js             # JavaScript functionality
└── README.md               # This file
```

## Features

### Pages Included

1. **Home Page (index.html)**
   - Hero section with call-to-action buttons
   - Featured services section
   - Featured products section
   - Why choose us section
   - Newsletter subscription
   - Professional footer

2. **About Us (pages/about.html)**
   - Company mission and vision
   - Core values
   - Team member profiles
   - Business statistics

3. **Services (pages/services.html)**
   - Complete service listing organized by categories:
     - Hair Services (cutting, coloring, styling, etc.)
     - Facial Services (various facial treatments)
     - Nail Services (manicure, pedicure, nail art, etc.)
     - Makeup Services (for events, weddings, etc.)
     - Other Services (threading, waxing, massage, etc.)
   - Quick booking buttons for each service
   - Service descriptions and pricing

4. **Products (pages/products.html)**
   - E-commerce product listing
   - Product categories:
     - Skincare products
     - Hair care products
     - Makeup products
     - Beauty tools & accessories
   - Filter functionality
   - Product reviews and ratings
   - Add to cart functionality

5. **Contact Us (pages/contact.html)**
   - Business contact information
   - Contact form
   - Business hours
   - Map placeholder
   - FAQ section

6. **Shopping Cart (pages/cart.html)**
   - View cart items
   - Adjust quantities
   - Remove items
   - Apply coupon codes
   - Order summary with tax and shipping
   - Proceed to checkout

## Features & Functionality

### Shopping Cart System
- Add items to cart from products page
- Update quantities
- Remove items
- Cart persists using browser localStorage
- Auto-calculating subtotal, tax, and total
- Coupon code support (demo codes: SAVE10, SAVE20, BEAUTY)

### Responsive Design
- Mobile-friendly navigation with hamburger menu
- Responsive grid layouts
- Optimized for all screen sizes (mobile, tablet, desktop)

### Product Filtering
- Filter products by category
- Real-time filter application

### Contact & Booking
- Contact form with validation
- Service booking capability
- Newsletter subscription

### Navigation
- Sticky navigation bar
- Real-time cart count display
- Active page highlighting
- Smooth mobile menu toggle

## Branding

### Logo
- Placeholder logo with "PB" text
- Located in the top-left corner of navigation
- Styled with white background and pink gradient background

### Colors
- Primary Color: #d4169f (Pink/Magenta)
- Secondary Color: #7c1f66 (Dark Magenta)
- Accent Color: #f77db6 (Light Pink)
- Text Color: #333 (Dark Gray)
- Background: #f9f7f4 (Light Cream)

## How to Use

### Opening the Website
1. Extract the project folder
2. Open `index.html` in a web browser
3. Navigate using the menu or click home

### Adding Products to Cart
1. Go to the Products page
2. Click "Add to Cart" button on any product
3. View cart by clicking the cart icon in the navigation
4. Manage quantities or remove items in the cart

### Making a Booking
1. Go to the Services page
2. Browse through service categories
3. Click "Book Now" to book a service

### Contacting
1. Go to Contact Us page
2. Fill out the contact form
3. Or use the contact information provided

## Customization Guide

### Changing Business Name
Replace "Beauty Parlour" with your business name throughout the HTML files

### Updating Contact Information
Edit the footer and contact page with:
- Phone number
- Email address
- Business hours
- Physical address

### Modifying Prices
Update service and product prices in:
- `index.html` (featured items)
- `pages/services.html` (all services)
- `pages/products.html` (all products)

### Adding New Products/Services
Copy an existing product or service card and modify:
- Name
- Description
- Price
- Icon (using Font Awesome icons)

### Changing Colors
Edit `:root` CSS variables in `styles/style.css`:
```css
:root {
    --primary-color: #d4169f;      /* Main brand color */
    --secondary-color: #7c1f66;    /* Dark variant */
    --accent-color: #f77db6;       /* Light variant */
    /* ... etc */
}
```

### Replacing Logo
Replace the "PB" text logo with an actual image:
1. Create an `images/` folder
2. Add your logo image
3. Replace the text with: `<img src="../images/logo.png" alt="Logo">`

## Technologies Used

- **HTML5** - Structure and content
- **CSS3** - Styling and responsive design
- **JavaScript (Vanilla)** - Interactivity and cart functionality
- **Font Awesome** - Icons for UI elements
- **localStorage API** - Persistent shopping cart

## Browser Compatibility

- Chrome/Chromium
- Firefox
- Safari
- Edge
- Mobile browsers (iOS Safari, Chrome Mobile)

## Performance Features

- Lightweight and fast loading
- No external dependencies except Font Awesome icons
- Optimized CSS with mobile-first approach
- Smooth animations and transitions

## Future Enhancement Ideas

1. Backend integration for real product/service management
2. Payment gateway integration (Stripe, PayPal)
3. Customer user accounts and login
4. Order tracking system
5. Admin dashboard for managing content
6. Appointment booking calendar system
7. Customer reviews and testimonials
8. Search functionality enhancement
9. Email notifications
10. Analytics integration

## Support & Customization

For customization needs:
1. Modify HTML files to change content
2. Update CSS variables for branding
3. Add new pages by copying existing page structure
4. Enhance JavaScript for additional functionality

## License

This website template is provided as-is for use by the beauty parlour owner.

---

**Made with ❤️ for Beauty Parlour Owners**

For questions or modifications, consult with a web developer.
