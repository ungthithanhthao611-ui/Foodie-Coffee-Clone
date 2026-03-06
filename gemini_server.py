from flask import Flask, request, jsonify
from flask_cors import CORS
from google import genai

app = Flask(__name__)
CORS(app)  # Cho phép React Native gọi API

# ✅ DANH SÁCH API KEYS - Thêm các key dự phòng vào đây
# Khi 1 key bị rate limit, tự động chuyển sang key tiếp theo
API_KEYS = [
    "AIzaSyCxU8NJOMWpGp3W4wpreZJ-iwBqrujP6t4",  # Key chính
    "AIzaSyBsxAPmjZCuf6zczg2d9cY-D2ADCSDHRi8",  # Key phụ 1
    "AIzaSyAJGPe0RJRj-1Y-_3UcVkwq1GzxUhnHgDw",  # Key phụ 2
    "AIzaSyAtTNfMprkISdFdEYOpJm_4kvs2G6usS58",  # Key phụ 3
    "AIzaSyDTVF6sLCWAj3uMv0McAFJca7yZrUySfCQ",  # Key phụ 4
]

current_key_index = 0
MODEL_NAME = "gemini-2.5-flash"

def get_client():
    """Lấy client với key hiện tại"""
    global current_key_index
    return genai.Client(api_key=API_KEYS[current_key_index])

def rotate_key():
    """Xoay sang key tiếp theo khi bị rate limit"""
    global current_key_index
    current_key_index = (current_key_index + 1) % len(API_KEYS)
    print(f"🔄 Đổi sang API key #{current_key_index + 1}/{len(API_KEYS)}")
    return get_client()

client = get_client()

import time

@app.route("/ask", methods=["POST"])
def ask_gemini():
    global client
    data = request.get_json()

    if not data or "message" not in data:
        return jsonify({
            "status": "error",
            "message": "Thiếu trường 'message' trong body"
        }), 400

    max_retries = len(API_KEYS)  # Thử tất cả các key
    
    for attempt in range(max_retries):
        try:
            response = client.models.generate_content(
                model=MODEL_NAME,
                contents=data["message"]
            )

            return jsonify({
                "status": "success",
                "model": MODEL_NAME,
                "reply": response.text
            })

        except Exception as e:
            error_str = str(e)
            print(f"❌ Ask error (attempt {attempt + 1}): {error_str}")
            
            # Nếu bị rate limit, xoay sang key tiếp theo
            if "429" in error_str or "RESOURCE_EXHAUSTED" in error_str:
                if attempt < max_retries - 1:
                    client = rotate_key()
                    time.sleep(1)  # Đợi 1s trước khi thử key mới
                    continue
            
            return jsonify({
                "status": "error",
                "message": error_str
            }), 500
    
    return jsonify({
        "status": "error",
        "message": "Tất cả API keys đều bị rate limit. Vui lòng đợi 1 phút."
    }), 429


@app.route("/analyze-image", methods=["POST"])
def analyze_image():
    """Phân tích hình ảnh và tìm sản phẩm tương tự"""
    global client
    data = request.get_json()
    
    if not data or "image" not in data:
        return jsonify({
            "status": "error",
            "message": "Thiếu trường 'image' (base64) trong body"
        }), 400
    
    base64_image = data["image"]
    products = data.get("products", [])
    
    # Retry logic - thử tất cả các key
    max_retries = len(API_KEYS)
    
    for attempt in range(max_retries):
        try:
            import base64 as b64
            
            # Tạo prompt để AI phân tích ảnh
            product_list = "\n".join([f"- ID: {p['id']}, Tên: {p['title']}, Giá: {p['price']}đ" for p in products[:20]])
            
            prompt = f"""Phân tích hình ảnh này và xác định sản phẩm trong ảnh.

Đây là danh sách sản phẩm có trong cửa hàng bánh Sweetness:
{product_list}

Hãy trả lời theo format JSON:
{{
  "detected": "mô tả ngắn về những gì nhìn thấy trong ảnh",
  "matches": [
    {{"id": <product_id>, "confidence": "high/medium/low"}}
  ]
}}

Nếu không nhận diện được sản phẩm nào, trả về matches rỗng.
CHỈ trả về JSON, không có text khác."""

            # Gọi Gemini với hình ảnh
            from google.genai import types
            
            response = client.models.generate_content(
                model=MODEL_NAME,
                contents=[
                    types.Part.from_bytes(
                        data=b64.b64decode(base64_image),
                        mime_type="image/jpeg"
                    ),
                    prompt
                ]
            )
            
            result_text = response.text.strip()
            print(f"🖼️ Image analysis raw: {result_text}")
            
            # Parse JSON từ response
            import json
            import re
            
            # Tìm JSON trong response
            json_match = re.search(r'\{.*\}', result_text, re.DOTALL)
            if json_match:
                result = json.loads(json_match.group())
                matched_products = []
                
                for match in result.get("matches", []):
                    product_id = match.get("id")
                    product = next((p for p in products if p["id"] == product_id), None)
                    if product:
                        matched_products.append(product)
                
                return jsonify({
                    "status": "success",
                    "detected": result.get("detected", ""),
                    "products": matched_products[:4],
                    "reply": f"Mình nhận diện được: {result.get('detected', 'sản phẩm')}"
                })
            else:
                return jsonify({
                    "status": "success",
                    "products": [],
                    "reply": "Mình không nhận diện được sản phẩm cụ thể trong ảnh."
                })
                
        except Exception as e:
            error_str = str(e)
            print(f"❌ Image analysis error (attempt {attempt + 1}): {error_str}")
            
            # Check for rate limit error (429) - xoay key thay vì chờ
            if "429" in error_str or "RESOURCE_EXHAUSTED" in error_str:
                if attempt < max_retries - 1:
                    client = rotate_key()
                    time.sleep(1)  # Đợi 1s trước khi thử key mới
                    continue
                else:
                    return jsonify({
                        "status": "error",
                        "message": "Tất cả API keys đều bị rate limit",
                        "reply": "⚠️ API đang quá tải!\n\nVui lòng đợi 1 phút rồi thử lại."
                    }), 429
            
            return jsonify({
                "status": "error",
                "message": error_str,
                "reply": "Không thể phân tích ảnh lúc này."
            }), 500
    
    return jsonify({
        "status": "error",
        "reply": "Đã hết số lần thử, vui lòng thử lại sau."
    }), 500


@app.route("/recommend-combo", methods=["POST"])
def recommend_combo():
    """Gợi ý combo thông minh dựa trên ngân sách và số người"""
    global client
    data = request.get_json()
    
    if not data or "products" not in data:
        return jsonify({"status": "error", "message": "Missing products data"}), 400
        
    budget = data.get("budget", 200000)
    num_people = data.get("num_people", 2)
    products = data["products"]
    
    # Retry logic
    max_retries = len(API_KEYS)
    for attempt in range(max_retries):
        try:
            # Tạo prompt tối ưu cho Gemini
            product_list_str = "\n".join([
                f"- ID {p['id']}: {p['title']} ({p['price']}đ) - SL tồn: {p['qty']}" 
                for p in products if p['qty'] > 0 and p['price'] > 5000
            ])
            
            prompt = f"""
            Bạn là chuyên gia tư vấn món ăn của Sweetness Bakery.
            Khách có ngân sách {budget}đ cho {num_people} người.
            Hãy chọn một combo tối ưu từ danh sách sau để SÁT VỚI NGÂN SÁCH NHẤT (ít nhất 90% ngân sách):
            
            {product_list_str}
            
            Yêu cầu:
            1. Tổng tiền KHÔNG được vượt quá {budget}đ.
            2. Đủ phần ăn cho {num_people} người (mỗi người ít nhất 1 món).
            3. Ưu tiên đa dạng món (bánh + nước nếu có).
            4. Trả về JSON duy nhất theo format này (không markdown):
            {{
                "name": "Tên combo sáng tạo (ví dụ: Combo Tiệc Ngọt)",
                "description": "Mô tả ngắn hấp dẫn tại sao nên chọn combo này",
                "items": [
                    {{"id": <product_id>, "qty": <quantity>}}
                ],
                "total_price": <calculated_total>
            }}
            """
            
            from google.genai import types
            
            response = client.models.generate_content(
                model=MODEL_NAME,
                contents=prompt,
                config=types.GenerateContentConfig(
                    response_mime_type="application/json"
                )
            )
            
            import json
            result = json.loads(response.text)
            
            # Enrich result with full product info
            enriched_items = []
            for item in result.get("items", []):
                prod = next((p for p in products if p["id"] == item["id"]), None)
                if prod:
                    enriched_items.append({
                        "productId": prod["id"],
                        "productName": prod["title"],
                        "quantity": item["qty"],
                        "price": prod["price"],
                        "photo": prod["photo"]
                    })
            
            return jsonify({
                "status": "success",
                "combo": {
                    "name": result.get("name", "Combo Đề Xuất"),
                    "description": result.get("description", ""),
                    "items": enriched_items,
                    "totalPrice": result.get("total_price", 0)
                }
            })

        except Exception as e:
            error_str = str(e)
            print(f"❌ Combo Recommendation Error (attempt {attempt + 1}): {error_str}")
            
            if "429" in error_str or "RESOURCE_EXHAUSTED" in error_str:
                if attempt < max_retries - 1:
                    client = rotate_key()
                    time.sleep(1)
                    continue
            
            return jsonify({"status": "error", "message": error_str}), 500
            
    return jsonify({"status": "error", "message": "Service unavailable"}), 503


if __name__ == "__main__":
    print("=" * 50)
    print("🚀 Gemini AI Server đang chạy!")
    print("📍 API Text: http://localhost:5000/ask")
    print("📍 API Image: http://localhost:5000/analyze-image")
    print("📱 Để mobile app kết nối, dùng IP máy tính thay vì localhost")
    print("⚠️  Lưu ý: Free tier có giới hạn 15 requests/phút")
    print("=" * 50)
    app.run(host='0.0.0.0', port=5000, debug=True)

