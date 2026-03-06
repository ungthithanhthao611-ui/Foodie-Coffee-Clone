const API_URL = "http://localhost:8080/api";

export const authProvider = {
  login: async ({ username, password }: any) => {
    const res = await fetch(`${API_URL}/auth/login`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        email: username,
        password,
      }),
    });

    if (!res.ok) {
      const errorData = await res.json().catch(() => ({}));
      throw new Error(errorData.message || "Sai email hoặc mật khẩu");
    }

    const data = await res.json();

    // ✅ Kiểm tra role ADMIN
    if (!data.user || data.user.role !== "ADMIN") {
      throw new Error("Chỉ ADMIN mới được đăng nhập vào hệ thống quản trị!");
    }

    // Lưu token và thông tin user
    localStorage.setItem("token", data.token);
    localStorage.setItem("user", JSON.stringify(data.user));
  },

  logout: async () => {
    localStorage.removeItem("token");
    localStorage.removeItem("user");
  },

  checkAuth: async () =>
    localStorage.getItem("token") ? Promise.resolve() : Promise.reject(),

  checkError: async (error: any) => {
    if (error.status === 401 || error.status === 403) {
      localStorage.removeItem("token");
      localStorage.removeItem("user");
      return Promise.reject();
    }
    return Promise.resolve();
  },

  getIdentity: async () => {
    const userStr = localStorage.getItem("user");
    if (!userStr) return Promise.reject();

    const user = JSON.parse(userStr);
    return {
      id: user.id,
      fullName: user.name,
      avatar: undefined,
    };
  },

  getPermissions: async () => {
    const userStr = localStorage.getItem("user");
    if (!userStr) return Promise.resolve("guest");

    const user = JSON.parse(userStr);
    return Promise.resolve(user.role);
  },
};
