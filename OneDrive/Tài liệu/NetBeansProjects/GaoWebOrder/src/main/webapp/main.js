let currentIndex = 0;
let direction = 1;
const slidesContainer = document.querySelector(".slides");
const slides = document.querySelectorAll(".slides img");
const totalSlides = slides.length;
const nextBtn = document.querySelector(".next");
const prevBtn = document.querySelector(".prev");

function showSlide(index) {
  const offset = -index * 100;
  slidesContainer.style.transform = `translateX(${offset}vw)`;
}

nextBtn.addEventListener("click", () => {
  direction = 1;
  currentIndex = (currentIndex + 1) % totalSlides;
  showSlide(currentIndex);
});

prevBtn.addEventListener("click", () => {
  direction = -1;
  currentIndex = (currentIndex - 1 + totalSlides) % totalSlides;
  showSlide(currentIndex);
});

setInterval(() => {
  if (currentIndex === totalSlides - 1) direction = -1;
  if (currentIndex === 0) direction = 1;
  currentIndex += direction;
  showSlide(currentIndex);
}, 3000);

showSlide(currentIndex);

function switchImage(img) {
  const product = img.closest('.product');
  const mainImage = product.querySelector('.main-image');

  if (mainImage) {
    mainImage.src = img.src;
  }
}

function toggleDetails(button) {
  const product = button.closest('.product');
  const detail = product.querySelector('.product-detail');
  if (detail.style.display === 'none' || detail.style.display === '') {
    detail.style.display = 'flex';
    button.textContent = 'Ẩn bớt';
  } else {
    detail.style.display = 'none';
    button.textContent = 'Xem thêm';
  }
}

let cart = [];

function addToCart(name, price) {
  const found = cart.find(p => p.name === name);
  if (found) {
    found.quantity++;
  } else {
    cart.push({ name, price, quantity: 1 });
  }
  updateCart();
}

function updateCart() {
  const body = document.getElementById("cart-body");
  const totalEl = document.getElementById("cart-total");
  body.innerHTML = "";
  let total = 0;

  cart.forEach((item, index) => {
    let tamTinh = item.price * item.quantity;
    total += tamTinh;

    const row = document.createElement("tr");
    row.innerHTML = `
      <td>${item.name}</td>
      <td>${item.price.toLocaleString()}đ</td>
      <td>${item.quantity}</td>
      <td>${tamTinh.toLocaleString()}đ</td>
      <td><button onclick="removeItem(${index})">Xoá</button></td>
    `;
    body.appendChild(row);
  });

  totalEl.textContent = total.toLocaleString() + "đ";
}

function removeItem(index) {
  cart.splice(index, 1);
  updateCart();
}

function checkout() {
  const tenKH = document.getElementById("name").value.trim();
  const sdt = document.getElementById("phone").value.trim();
  const diaChi = document.getElementById("address").value.trim();
  const maGao = document.getElementById("gao").value;
  const soLuong = document.getElementById("quantity").value;

  if (!tenKH || !sdt || !diaChi || !soLuong) {
    alert("Vui lòng nhập đầy đủ thông tin!");
    return;
  }

  const data = new URLSearchParams();
  data.append("tenKH", tenKH);
  data.append("sdt", sdt);
  data.append("diaChi", diaChi);
  data.append("maGao", maGao);
  data.append("soLuong", soLuong);

  fetch("OrderServlet", {
    method: "POST",
    body: data
  })
    .then(res => res.text())
    .then(msg => {
      if (msg === "OK") {
        alert("🎉 Đặt hàng thành công!");
        document.getElementById("orderForm").reset();
      } else {
        alert("❌ Có lỗi xảy ra: " + msg);
      }
    });
}

function getMaGao(tenGao) {
  if (tenGao.includes("ST25")) return 1;
  if (tenGao.includes("Lài")) return 2;
  if (tenGao.includes("Nàng Thơm")) return 3;
  return 1; // mặc định
}
function submitForm(event) {
  event.preventDefault(); // Ngăn reload

  const form = document.getElementById("order-form");
  const formData = new FormData(form);

  fetch("OrderServlet", {
    method: "POST",
    body: formData,
  })
    .then((res) => res.text())
    .then((data) => {
      const resultBox = document.getElementById("order-result");
      if (data === "OK") {
        resultBox.innerHTML = "<p style='color:green;'>Đặt hàng thành công!</p>";
        form.reset();
      } else if (data === "DUPLICATE_MADH") {
        resultBox.innerHTML = "<p style='color:orange;'>Mã đơn hàng đã tồn tại!</p>";
      } else {
        resultBox.innerHTML = "<p style='color:red;'>Có lỗi xảy ra khi đặt hàng!</p>";
      }
    })
    .catch((err) => {
      console.error("Lỗi:", err);
      document.getElementById("order-result").innerHTML = "<p style='color:red;'>Kết nối máy chủ thất bại.</p>";
    });
}
// Hiển thị phản hồi nếu có
window.onload = function () {
    const params = new URLSearchParams(window.location.search);
    const status = params.get('status');
    if (status === 'ok') {
        document.getElementById('order-result').innerHTML = "<p class='thankyou-msg'>💚 Đặt hàng thành công! Cảm ơn quý khách.</p>";
    }
};



