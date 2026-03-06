import {
  List,
  Datagrid,
  TextField,
  EmailField,
  EditButton,
  Edit,
  Show,
  SimpleForm,
  TextInput,
  SelectInput,
  TabbedShowLayout,
  Tab,
  ReferenceManyField,
  DateField,
  NumberField,
  useRecordContext,
  FunctionField,
  SimpleShowLayout,
  useNotify,
  useRefresh,
  useDelete,
  Button,
  ShowButton,
} from "react-admin";
import { Chip, Box, Typography, Alert } from "@mui/material";
import DeleteForeverIcon from "@mui/icons-material/DeleteForever";

/* ======================== USER LIST ======================== */
export const UserList = () => (
  <List>
    <Datagrid rowClick={false}>
      <TextField source="id" label="ID" />
      <TextField source="name" label="Tên" />
      <EmailField source="email" label="Email" />

      <FunctionField
        label="Vai trò"
        render={(record: any) => (
          <Chip
            label={record.role}
            color={record.role === "ADMIN" ? "error" : "primary"}
            size="small"
          />
        )}
      />

      <DateField source="createdAt" label="Ngày tạo" showTime />

      {/* ACTIONS */}
      <ShowButton label="Xem" />
      <EditButton label="Sửa" />
      <DeleteWithConfirm />
    </Datagrid>
  </List>
);

/* ======================== DELETE BUTTON ======================== */
const DeleteWithConfirm = () => {
  const record = useRecordContext();
  const notify = useNotify();
  const refresh = useRefresh();
  const [deleteOne] = useDelete();

  if (!record) return null;

  const handleDelete = () => {
    if (record.role === "ADMIN") {
      notify("❌ Không thể xóa ADMIN", { type: "warning" });
      return;
    }

    if (window.confirm(`Xóa user ${record.name}?`)) {
      deleteOne(
        "users",
        { id: record.id, previousData: record },
        {
          onSuccess: () => {
            notify("✅ Xóa thành công", { type: "success" });
            refresh();
          },
          onError: (e: any) =>
            notify(e.message || "Lỗi xóa", { type: "error" }),
        }
      );
    }
  };

  return (
    <Button
      label="Xóa"
      onClick={handleDelete}
      sx={{ color: "error.main" }}
      disabled={record.role === "ADMIN"}
    >
      <DeleteForeverIcon />
    </Button>
  );
};

/* ======================== USER SHOW ======================== */
export const UserShow = () => (
  <Show>
    <TabbedShowLayout>

      {/* TAB 1: INFO */}
      <Tab label="📋 Thông tin">
        <SimpleShowLayout>
          <TextField source="id" label="ID" />
          <TextField source="name" label="Tên" />
          <EmailField source="email" label="Email" />
          <FunctionField
            label="Vai trò"
            render={(record: any) => (
              <Chip
                label={record.role}
                color={record.role === "ADMIN" ? "error" : "primary"}
              />
            )}
          />
          <DateField source="createdAt" label="Ngày tạo" showTime />
        </SimpleShowLayout>
      </Tab>

      {/* TAB 2: TẤT CẢ ĐƠN HÀNG */}
      <Tab label="📦 Đơn hàng">
        <ReferenceManyField
          reference="orders"
          target="user_id"
        >
          <Datagrid>
            <TextField source="orderId" label="Mã đơn" />
            <DateField source="orderDate" label="Ngày đặt" showTime />
            <NumberField
              source="totalAmount"
              label="Tổng tiền"
              options={{ style: "currency", currency: "VND" }}
            />
            <FunctionField
              label="Trạng thái"
              render={(record: any) => {
                const statusColors: any = {
                  PENDING: "warning",
                  CONFIRMED: "info",
                  PROCESSING: "secondary",
                  DELIVERING: "primary",
                  COMPLETED: "success",
                  CANCELLED: "error",
                };
                return (
                  <Chip
                    label={record.orderStatus}
                    color={statusColors[record.orderStatus] || "default"}
                    size="small"
                  />
                );
              }}
            />
            <TextField source="paymentMethod" label="Thanh toán" />
          </Datagrid>
        </ReferenceManyField>
      </Tab>

      {/* TAB 3: ĐƠN HỦY */}
      <Tab label="❌ Đơn hủy">
        <ReferenceManyField
          reference="orders"
          target="user_id"
          filter={{ status: "CANCELLED" }}
        >
          <Datagrid>
            <TextField source="id" label="Mã đơn" />
            <DateField source="createdAt" label="Ngày đặt" showTime />
            <NumberField
              source="totalAmount"
              label="Tổng tiền"
              options={{ style: "currency", currency: "VND" }}
            />
            <TextField source="cancelReason" label="Lý do hủy" />
          </Datagrid>
        </ReferenceManyField>

        <Alert severity="warning" sx={{ mt: 2 }}>
          Đơn đã hủy không thể khôi phục
        </Alert>
      </Tab>

    </TabbedShowLayout>
  </Show>
);

/* ======================== USER EDIT ======================== */
export const UserEdit = () => (
  <Edit>
    <SimpleForm>
      <TextInput source="id" disabled />
      <TextInput source="name" label="Tên" />
      <TextInput source="email" disabled />
      <SelectInput
        source="role"
        label="Vai trò"
        choices={[
          { id: "USER", name: "USER" },
          { id: "ADMIN", name: "ADMIN" },
        ]}
      />

      <Alert severity="warning" sx={{ mt: 2 }}>
        ⚠️ Chỉ sửa vai trò khi chắc chắn
      </Alert>
    </SimpleForm>
  </Edit>
);
