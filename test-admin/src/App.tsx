import { Admin, Resource, defaultTheme } from "react-admin";

// DataProvider + AuthProvider
import { dataProvider } from "./dataProvider";
import { authProvider } from "./authProvider";

// Custom Login Page
import LoginPage from "./LoginPage";

// Resources
import { ProductList, ProductEdit, ProductCreate } from "./products";
import { CategoryList, CategoryEdit, CategoryCreate } from "./categories";
import { CartList, CartShow } from "./carts";
import { OrderList, OrderEdit } from "./order";
import { VoucherList, VoucherCreate, VoucherEdit } from "./vouchers";
import { UserList, UserEdit, UserShow } from "./users";

// Icons
import ShoppingCartIcon from "@mui/icons-material/ShoppingCart";
import CategoryIcon from "@mui/icons-material/Category";
import ReceiptLongIcon from "@mui/icons-material/ReceiptLong";
import InventoryIcon from "@mui/icons-material/Inventory";
import LocalOfferIcon from "@mui/icons-material/LocalOffer";
import PeopleIcon from "@mui/icons-material/People";
import ChatIcon from "@mui/icons-material/Chat";

// Chat Admin
import ChatAdmin from "./ChatAdmin";
import Dashboard from "./Dashboard";

// 🌿 THEME CẬP NHẬT: HIỆN ĐẠI & TINH TẾ
const myTheme = {
  ...defaultTheme,
  palette: {
    mode: 'light' as const,
    primary: { main: '#2563eb' }, // Royal Blue
    secondary: { main: '#7c3aed' }, // Deep Purple
    background: {
      default: '#f8fafc', // Màu nền xám xanh rất nhẹ (Slate 50) - Giúp mắt dễ chịu
      paper: '#ffffff',
    },
    text: {
      primary: '#1e293b', // Chữ màu xám đậm (Slate 800)
      secondary: '#64748b',
    },
    error: { main: '#ef4444' },
    success: { main: '#10b981' },
  },
  typography: {
    fontFamily: '"Plus Jakarta Sans", "Inter", sans-serif',
    h6: { fontWeight: 700, letterSpacing: '-0.01em' },
    button: { textTransform: 'none' as const, fontWeight: 600 },
  },
  shape: {
    borderRadius: 12,
  },
  components: {
    MuiAppBar: {
      styleOverrides: {
        root: {
          backgroundColor: 'rgba(255, 255, 255, 0.9)',
          backdropFilter: 'blur(8px)', // Hiệu ứng làm mờ nền khi cuộn
          color: '#1e293b',
          boxShadow: 'none',
          borderBottom: '1px solid #e2e8f0',
        },
      },
    },
    MuiPaper: {
      styleOverrides: {
        root: {
          borderRadius: 12,
          boxShadow: '0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px -1px rgba(0, 0, 0, 0.1)',
          border: '1px solid #f1f5f9', // Viền mảnh bao quanh các khối
        },
      },
    },
    MuiButton: {
      styleOverrides: {
        root: {
          padding: '8px 16px',
          borderRadius: 8,
        },
        containedPrimary: {
          boxShadow: '0 4px 6px -1px rgba(37, 99, 235, 0.2)',
        }
      },
    },
    RaSidebar: {
      styleOverrides: {
        root: {
          '& .RaSidebar-fixed': {
            backgroundColor: '#ffffff',
            borderRight: '1px solid #e2e8f0',
          }
        }
      }
    },
    MuiTableCell: {
      styleOverrides: {
        head: {
          backgroundColor: '#f8fafc',
          color: '#475569',
          fontWeight: 700,
          textTransform: 'uppercase' as const,
          fontSize: '0.75rem',
        },
      }
    },
    MuiTableRow: {
      styleOverrides: {
        root: {
          '&:hover': {
            backgroundColor: '#f1f5f9 !important',
          },
        },
      },
    },
  },
};

export const App = () => (
  <Admin
    dataProvider={dataProvider}
    authProvider={authProvider}
    loginPage={LoginPage}
    theme={myTheme}
    dashboard={Dashboard}
  >
    <Resource
      name="products"
      list={ProductList}
      edit={ProductEdit}
      create={ProductCreate}
      icon={InventoryIcon}
      options={{ label: "Sản phẩm" }}
    />

    <Resource
      name="categories"
      list={CategoryList}
      edit={CategoryEdit}
      create={CategoryCreate}
      icon={CategoryIcon}
      options={{ label: "Danh mục" }}
    />

    <Resource
      name="orders"
      list={OrderList}
      edit={OrderEdit}
      icon={ReceiptLongIcon}
      options={{ label: "Đơn hàng" }}
    />

    <Resource
      name="vouchers"
      list={VoucherList}
      create={VoucherCreate}
      edit={VoucherEdit}
      icon={LocalOfferIcon}
      options={{ label: "Mã giảm giá" }}
    />

    <Resource
      name="carts"
      list={CartList}
      show={CartShow}
      icon={ShoppingCartIcon}
      options={{ label: "Giỏ hàng" }}
    />

    <Resource
      name="users"
      list={UserList}
      edit={UserEdit}
      show={UserShow}
      icon={PeopleIcon}
      options={{ label: "Người dùng" }}
    />

    <Resource
      name="chat"
      list={ChatAdmin}
      icon={ChatIcon}
      options={{ label: "Tin nhắn" }}
    />
  </Admin>
);