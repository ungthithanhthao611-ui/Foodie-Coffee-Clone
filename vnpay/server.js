import express from "express";
import cors from "cors";
import "dotenv/config";
import { VNPay } from "vnpay";

const app = express();
app.use(cors());
app.use(express.json());

const PORT = process.env.PORT || 3000;

// ================================
// INIT VNPAY
// ================================
const vnpay = new VNPay({
  tmnCode: process.env.VNP_TMN_CODE,
  secureSecret: process.env.VNP_HASH_SECRET,
  testMode: true, // sandbox
});

// ================================
// CREATE PAYMENT URL
// ================================
app.get("/payment", (req, res) => {
  try {
    const ipAddr =
      req.headers["x-forwarded-for"] ||
      req.socket.remoteAddress ||
      "127.0.0.1";

    const amountVND = 1000000; // 1.000.000đ

    const paymentUrl = vnpay.buildPaymentUrl({
      vnp_Amount: amountVND * 100, // 🔴 BẮT BUỘC nhân 100
      vnp_IpAddr: ipAddr,
      vnp_TxnRef: Date.now().toString(),
      vnp_OrderInfo: "Thanh toan don hang DEMO",
      vnp_ReturnUrl: `http://localhost:${PORT}/vnpay-return`,
    });

    console.log("✅ Payment URL:", paymentUrl);

    res.json({
      success: true,
      paymentUrl,
    });
  } catch (err) {
    console.error("❌ Create payment error:", err);
    res.status(500).json({ error: "Create payment failed" });
  }
});

// ================================
// VNPAY RETURN (CALLBACK)
// ================================
app.get("/vnpay-return", (req, res) => {
  try {
    const query = req.query;

    console.log("🔁 VNPay return:", query);

    const isValid = vnpay.verifyReturnUrl(query);

    if (!isValid) {
      return res.status(400).send("❌ Sai chữ ký VNPay");
    }

    if (query.vnp_ResponseCode === "00") {
      // ✅ THANH TOÁN THÀNH CÔNG
      return res.send(`
        <h2 style="color:green">✅ Thanh toán thành công!</h2>
        <p>Mã giao dịch: ${query.vnp_TxnRef}</p>
        <p>Số tiền: ${Number(query.vnp_Amount) / 100} VND</p>
      `);
    } else {
      return res.send(`
        <h2 style="color:red">❌ Thanh toán thất bại</h2>
        <p>Mã lỗi: ${query.vnp_ResponseCode}</p>
      `);
    }
  } catch (err) {
    console.error("❌ Verify error:", err);
    res.status(500).send("Lỗi xử lý VNPay return");
  }
});

// ================================
// START SERVER
// ================================
app.listen(PORT, () => {
  console.log(`🚀 VNPay server running at http://localhost:${PORT}`);
});
