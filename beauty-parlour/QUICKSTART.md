# Pritis Beauty World - Quick Start Guide

Welcome! Your professional e-commerce website for Pritis Beauty World is ready to use.

## 📁 Project Files Overview

```
beauty-parlour/
├── index.html              👈 Start here - Home page
├── config.json             📋 Business information config file
├── README.md               📖 Full documentation
│
├── pages/
│   ├── about.html          About your business
│   ├── services.html       All beauty services
│   ├── products.html       Beauty products store
│   ├── contact.html        Contact form & info
│   └── cart.html           Shopping cart
│
├── styles/
│   └── style.css           All styling & layout
│
└── scripts/
    └── main.js             All interactive features
```

## 🚀 How to Get Started

### 1. **Open the Website**
   - Simply open `index.html` in any web browser
   - The website is fully functional immediately

### 2. **Customize Your Information**
   Edit these sections to add your business details:
   
   **In index.html and other pages:**
   - Phone: +1 (555) 123-4567 → Your phone number
   - Email: info@beautyparlour.com → Your email
   - Hours: 9 AM - 9 PM Daily → Your hours
   - Address: 123 Beauty Street... → Your address

   **Or update config.json** (centralized configuration)

### 3. **Key Pages to Know**

   | Page | Purpose |
   |------|---------|
   | `index.html` | Home with featured services/products |
   | `about.html` | Your story, team, and statistics |
   | `services.html` | Complete list of services offered |
   | `products.html` | Beauty products for sale |
   | `contact.html` | Contact form and business info |
   | `cart.html` | Shopping cart for products |

## 🎨 Customization Quick Tips

### Change Logo
**Current:** "PB" text logo
**To change:** Replace with your logo image
```html
<!-- In navigation (around line 20 in each HTML file) -->
<div class="logo-text">PB</div>  <!-- Change this to your initials or add an image -->
```

### Update Business Name
Replace "Beauty Parlour" with your actual name throughout the files

### Add Your Phone Number
Find and replace: `+1 (555) 123-4567`

### Update Email
Find and replace: `info@beautyparlour.com`

### Change Colors
Edit `styles/style.css` line 6-14:
```css
:root {
    --primary-color: #d4169f;      /* Main brand color (currently pink) */
    --secondary-color: #7c1f66;    /* Dark variant */
    --accent-color: #f77db6;       /* Light variant */
}
```

## ✨ Features Your Website Has

✅ **Responsive Design** - Works on phones, tablets, and desktops
✅ **Shopping Cart** - Add products, adjust quantities, calculate total
✅ **Service Booking** - Customers can book services
✅ **Contact Form** - Get customer inquiries
✅ **Newsletter Signup** - Build your email list
✅ **Product Filtering** - Easy product browsing
✅ **Social Media Links** - Facebook, Instagram, Twitter, YouTube
✅ **Team Showcase** - Introduce your staff
✅ **Mobile Menu** - Hamburger menu for mobile
✅ **Local Storage** - Cart data saved in browser

## 🛒 How the Shopping Cart Works

1. Customer clicks "Add to Cart" on any product
2. Item is added to cart (saved in browser)
3. Cart count appears in top navigation (small red circle)
4. Customer can view cart, adjust quantities, remove items
5. Tax (10%) and Shipping ($5) are auto-calculated
6. "Proceed to Checkout" button ready for payment integration

## 📝 Services Included

Your website comes with these service categories:
- 💇 Hair Services (6 services)
- 💆 Facial Services (6 services)
- 💅 Nail Services (6 services)
- 💄 Makeup Services (6 services)
- 🌿 Other Services (4 services)

**Update prices and descriptions** in `pages/services.html`

## 🛍️ Products Included

Your website includes 24 pre-loaded products:
- 6 Skincare products
- 6 Hair care products
- 6 Makeup products
- 6 Tools & Accessories

**Edit product names, prices, descriptions** in `pages/products.html`

## 🔐 Demo Coupon Codes (For Testing)

Try these coupon codes on the cart page:
- `SAVE10` - 10% off
- `SAVE20` - 20% off
- `BEAUTY` - 15% off

## 📧 Coupon Codes Configuration

Edit `config.json` to add your own coupon codes:
```json
"coupons": [
  {"code": "YOURCODE", "discount": 0.15, "description": "15% off"},
  {"code": "NEWYEAR", "discount": 0.25, "description": "25% off"}
]
```

## 💡 Tips for Success

1. **Add real images** - Replace placeholder icons with real product/service photos
2. **Write compelling descriptions** - Make your services stand out
3. **Set realistic prices** - Make sure prices reflect your market
4. **Update team information** - Add real team member details
5. **Add testimonials** - Consider adding customer reviews section
6. **Set up social media links** - Connect your social accounts
7. **Enable form handling** - Connect contact form to email service

## 🔌 Next Steps for a Live Website

To go live, you'll need:

1. **Web Hosting** - Get from providers like:
   - Bluehost
   - GoDaddy
   - HostGator
   - Netlify (free option)

2. **Domain Name** - Buy a domain (yourbeautyparlour.com)

3. **Payment Gateway** (optional but recommended):
   - Stripe
   - PayPal
   - Square
   - Razorpay

4. **Email Setup** - For contact form responses:
   - Formspree
   - EmailJS
   - Backend service

5. **Analytics** - Track visitors:
   - Google Analytics
   - Hotjar

## 📱 Mobile Optimization

✅ Website is fully mobile responsive
✅ Hamburger menu for mobile navigation
✅ Touch-friendly buttons
✅ Fast loading times

Test on your phone to see how it looks!

## 🎯 Making It Your Own

### Essential Changes:
1. [ ] Update business name
2. [ ] Add your phone number
3. [ ] Add your email
4. [ ] Update address and hours
5. [ ] Add your logo image
6. [ ] Update team member information
7. [ ] Customize service offerings
8. [ ] Update product prices

### Recommended Changes:
1. [ ] Add business photos
2. [ ] Write compelling descriptions
3. [ ] Update social media links
4. [ ] Add customer testimonials
5. [ ] Set up email notifications
6. [ ] Configure payment processing

## ❓ FAQ

**Q: Can I add more services/products?**
A: Yes! Copy any service or product card and customize it.

**Q: How do I add images?**
A: Create an `images/` folder and update the HTML with image paths.

**Q: How do I handle payments?**
A: You'll need to integrate a payment gateway like Stripe or PayPal.

**Q: How do I know who contacted me?**
A: Use Formspree or connect to your email service.

**Q: Can I change the colors?**
A: Yes! Edit the CSS color variables in `styles/style.css`.

## 📞 Support Resources

- **HTML/CSS/JavaScript Help:** W3Schools.com
- **Icons:** FontAwesome.com (already included)
- **Web Hosting:** Search "free web hosting" or "affordable web hosting"
- **Payment Processing:** Stripe.com, PayPal.com

## 🎉 You're All Set!

Your professional beauty parlour website is ready to:
- 🌐 Attract customers online
- 📸 Showcase your services and products
- 💰 Sell beauty products
- 📋 Collect customer inquiries
- 📱 Look great on all devices

**Start by opening `index.html` in your browser and exploring!**

---

**Happy selling! 💅✨**

For more detailed information, see README.md
