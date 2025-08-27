-- Utilisateurs
CREATE TABLE users (
  id UUID PRIMARY KEY,
  phone VARCHAR(15) UNIQUE,
  email VARCHAR(100) UNIQUE,
  role ENUM('buyer', 'seller', 'admin'),
  verified BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Vendeurs
CREATE TABLE sellers (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  shop_name VARCHAR(100),
  description TEXT,
  is_verified BOOLEAN DEFAULT false,
  verification_doc_url TEXT,
  selfie_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Produits
CREATE TABLE products (
  id UUID PRIMARY KEY,
  seller_id UUID REFERENCES sellers(id),
  name JSONB, -- {"fr": "Robe Wax", "en": "Wax Dress", "dioula": "Wax"}
  description JSONB,
  price_xof INT,
  category VARCHAR(50),
  stock INT,
  images TEXT[],
  status ENUM('active', 'draft', 'suspended'),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Commandes
CREATE TABLE orders (
  id UUID PRIMARY KEY,
  buyer_id UUID REFERENCES users(id),
  items JSONB, -- [{product_id, qty, price}]
  total_xof INT,
  delivery_address JSONB,
  status ENUM('pending', 'paid', 'shipped', 'delivered'),
  tracking_number VARCHAR(20),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Avis
CREATE TABLE reviews (
  id UUID PRIMARY KEY,
  order_id UUID REFERENCES orders(id),
  product_id UUID,
  seller_id UUID,
  rating INT CHECK (rating BETWEEN 1 AND 5),
  comment TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);