import {
    List,
    Datagrid,
    TextField,
    DateField,
    NumberField,
    Edit,
    SimpleForm,
    SelectInput,
    TextInput,
    NumberInput,
    EditButton,
    useRecordContext,
    FunctionField,
} from "react-admin";
import { useEffect, useState } from "react";

// URL gốc ảnh
const IMAGE_BASE_URL = "http://localhost:8080/images/";

// --- Đã chuyển đổi sang Tiếng Anh ---
const statusChoices = [
    { id: "PENDING", name: "Chờ xác nhận" },
    { id: "PAID", name: "Đã thanh toán" },
    { id: "SHIPPING", name: "Đang giao hàng" },
    { id: "COMPLETED", name: "Hoàn thành" },
    { id: "CANCELLED", name: "Đã hủy" },
];

// --- COMPONENT CON: HIỂN THỊ CHI TIẾT SẢN PHẨM ---
const OrderItemsTable = () => {
    const record = useRecordContext();
    const [items, setItems] = useState<any[]>([]);

    useEffect(() => {
        if (record && record.id) {
            fetch(`http://localhost:8080/api/orders/${record.id}/items`)
                .then((res) => res.json())
                .then((data) => setItems(data))
                .catch((err) => console.error("Error loading products:", err));
        }
    }, [record]);

    if (!items.length) return <p>Đang tải hoặc đơn hàng rỗng...</p>;

    return (
        <div style={{ margin: "20px 0", border: "1px solid #ddd", borderRadius: "8px", overflow: "hidden" }}>
            <h3 style={{ backgroundColor: "#f5f5f5", padding: "10px", margin: 0 }}>📦 Chi tiết sản phẩm</h3>
            <table style={{ width: "100%", borderCollapse: "collapse" }}>
                <thead>
                    <tr style={{ backgroundColor: "#fafafa", borderBottom: "1px solid #eee" }}>
                        <th style={{ padding: "10px", textAlign: "left" }}>Ảnh</th>
                        <th style={{ padding: "10px", textAlign: "left" }}>Tên sản phẩm</th>
                        <th style={{ padding: "10px", textAlign: "center" }}>SL</th>
                        <th style={{ padding: "10px", textAlign: "right" }}>Đơn giá</th>
                        <th style={{ padding: "10px", textAlign: "right" }}>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    {items.map((item, index) => (
                        <tr key={index} style={{ borderBottom: "1px solid #eee" }}>
                            <td style={{ padding: "10px" }}>
                                <img
                                    src={`${IMAGE_BASE_URL}${item.productPhoto}`}
                                    alt="img"
                                    style={{ width: "50px", height: "50px", objectFit: "cover", borderRadius: "4px", border: "1px solid #ddd" }}
                                    onError={(e: any) => e.target.src = "https://via.placeholder.com/50"}
                                />
                            </td>
                            <td style={{ padding: "10px" }}>{item.productName}</td>
                            <td style={{ padding: "10px", textAlign: "center" }}>x{item.quantity}</td>
                            <td style={{ padding: "10px", textAlign: "right" }}>
                                {new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(item.price)}
                            </td>
                            <td style={{ padding: "10px", textAlign: "right", fontWeight: "bold" }}>
                                {new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(item.price * item.quantity)}
                            </td>
                        </tr>
                    ))}
                </tbody>
            </table>
        </div>
    );
};

// --- 1. Danh sách đơn hàng (Order List) ---
export const OrderList = () => (
    <List>
        <Datagrid rowClick="edit">
            <TextField source="id" label="Mã đơn hàng" />
            <TextField source="email" label="Khách hàng" />
            <DateField source="orderDate" label="Ngày đặt" />

            <FunctionField
                label="Trạng thái"
                render={(record: any) => {
                    let color = '#000';
                    if (record.orderStatus === 'PENDING') color = 'orange';
                    if (record.orderStatus === 'COMPLETED') color = 'green';
                    if (record.orderStatus === 'CANCELLED') color = 'red';

                    let statusText = record.orderStatus;
                    const statusMap: { [key: string]: string } = {
                        'PENDING': 'Chờ xác nhận',
                        'PAID': 'Đã thanh toán',
                        'SHIPPING': 'Đang giao hàng',
                        'COMPLETED': 'Hoàn thành',
                        'CANCELLED': 'Đã hủy'
                    };
                    if (statusMap[record.orderStatus]) statusText = statusMap[record.orderStatus];

                    return <span style={{ color, fontWeight: 'bold' }}>{statusText}</span>;
                }}
            />

            <FunctionField
                label="Thanh toán"
                render={(record: any) => {
                    const method = record.paymentMethod?.toUpperCase() || 'COD';
                    const isCOD = method === 'COD' || method === 'CASH';
                    return (
                        <span style={{
                            fontWeight: 'bold',
                            color: isCOD ? '#2e7d32' : '#1976d2',
                            padding: '4px 8px',
                            borderRadius: '4px',
                            backgroundColor: isCOD ? '#e8f5e9' : '#e3f2fd'
                        }}>
                            {isCOD ? '💵 COD' : '💳 VNPay'}
                        </span>
                    );
                }}
            />

            <NumberField
                source="totalAmount"
                label="Tổng tiền"
                options={{ style: 'currency', currency: 'VND' }}
                style={{ fontWeight: 'bold', color: '#d32f2f' }}
            />
            <EditButton />
        </Datagrid>
    </List>
);

// --- 2. Chỉnh sửa & Xem chi tiết (Order Edit) ---
export const OrderEdit = () => (
    <Edit>
        <SimpleForm>
            <div style={{ display: 'flex', gap: '20px', width: '100%' }}>
                <TextInput source="id" disabled label="Mã đơn hàng" style={{ flex: 1 }} />
                <TextInput source="email" disabled label="Email khách hàng" style={{ flex: 2 }} />
                <DateField source="orderDate" label="Ngày đặt" style={{ flex: 1, paddingTop: '15px' }} />
            </div>

            {/* Component hiển thị danh sách sản phẩm */}
            <OrderItemsTable />

            <div style={{ display: 'flex', gap: '20px', width: '100%', marginTop: '20px', borderTop: '1px solid #ccc', paddingTop: '20px' }}>
                <NumberInput
                    source="totalAmount"
                    disabled
                    label="Tổng tiền (VND)"
                    style={{ flex: 1 }}
                />

                <SelectInput
                    source="orderStatus"
                    label="Trạng thái đơn hàng"
                    choices={statusChoices}
                    style={{ flex: 1 }}
                />
            </div>
        </SimpleForm>
    </Edit>
);