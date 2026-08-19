# create static website

```
npx create-react-app app -y
cd app
npm install react-router-dom

```

setup pages desired

Here's a simple React application with three pages: Home, Contact Us, and About. We'll use **React Router** for navigation and set up a simple static site using **npm** commands for building and serving static files.

### Step 1: Setting up the React project
Run the following commands to create and set up your React app:

```bash
npx create-react-app my-static-site
cd my-static-site
npm install react-router-dom
```

### Step 2: Creating the React components

In the `src` folder, create three components for the Home, Contact Us, and About pages.

#### 1. **Home.js**
```jsx
import React from 'react';

function Home() {
  return (
    <div>
      <h1>Welcome to the Home Page</h1>
      <p>This is the homepage of our static React site.</p>
    </div>
  );
}

export default Home;
```

#### 2. **Contact.js**
```jsx
import React from 'react';

function Contact() {
  return (
    <div>
      <h1>Contact Us</h1>
      <p>Email: contact@example.com</p>
    </div>
  );
}

export default Contact;
```

#### 3. **About.js**
```jsx
import React from 'react';

function About() {
  return (
    <div>
      <h1>About Us</h1>
      <p>We are a company that creates static React sites.</p>
    </div>
  );
}

export default About;
```

### Step 3: Setting up Routing

Now, modify the `src/App.js` to include routing using **React Router**.

#### **App.js**
```jsx
import React from 'react';
import { BrowserRouter as Router, Route, Routes, Link } from 'react-router-dom';
import Home from './Home';
import Contact from './Contact';
import About from './About';

function App() {
  return (
    <Router>
      <div>
        <nav>
          <ul>
            <li><Link to="/">Home</Link></li>
            <li><Link to="/about">About Us</Link></li>
            <li><Link to="/contact">Contact Us</Link></li>
          </ul>
        </nav>

        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/about" element={<About />} />
          <Route path="/contact" element={<Contact />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;
```

### Step 4: Serving the Static Site

1. **Build the project**: Run the following command to create an optimized production build:

```bash
npm run build
```


2. **Serve the static files**: You can use `serve` to serve the static site locally. First, install the `serve` package:

```bash
npm install -g serve
```

Then serve the static files:
```bash
serve -s build
```

we are going to get the build static files onto the s3 bucket an open thebucket.

run sync next to get the items onto the bucket 

now we have a problem when we refresh the bucket, we wont be able to go to the page because the error page doesnt exist, so we will change the error page to index.html to ensure it keeps redirecting to that same index.html page. (we avoid cloudfront with this sue case


next setup a redirectionRule)
now try contact-us/, this should redirect to contact page