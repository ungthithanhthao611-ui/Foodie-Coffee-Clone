import { useState } from "react";
import { useLogin, useNotify } from "react-admin";
import {
    Box,
    Card,
    CardContent,
    TextField,
    Button,
    Typography,
    CircularProgress,
    Alert,
    InputAdornment,
    IconButton,
} from "@mui/material";
import { Visibility, VisibilityOff, AdminPanelSettings } from "@mui/icons-material";

const LoginPage = () => {
    const [email, setEmail] = useState("");
    const [password, setPassword] = useState("");
    const [showPassword, setShowPassword] = useState(false);
    const [loading, setLoading] = useState(false);
    const [error, setError] = useState("");

    const login = useLogin();
    const notify = useNotify();

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();
        setLoading(true);
        setError("");

        try {
            await login({ username: email, password });
            notify("Đăng nhập thành công!", { type: "success" });
        } catch (err: any) {
            setError(err.message || "Đăng nhập thất bại");
            notify(err.message || "Đăng nhập thất bại", { type: "error" });
        } finally {
            setLoading(false);
        }
    };

    return (
        <Box
            sx={{
                minHeight: "100vh",
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                background: "linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%)",
                position: "relative",
                overflow: "hidden",
            }}
        >
            {/* Animated Background Elements */}
            <Box
                sx={{
                    position: "absolute",
                    width: "400px",
                    height: "400px",
                    borderRadius: "50%",
                    background: "radial-gradient(circle, rgba(16,185,129,0.15) 0%, transparent 70%)",
                    top: "-100px",
                    right: "-100px",
                    animation: "pulse 4s ease-in-out infinite",
                    "@keyframes pulse": {
                        "0%, 100%": { transform: "scale(1)", opacity: 0.5 },
                        "50%": { transform: "scale(1.1)", opacity: 0.8 },
                    },
                }}
            />
            <Box
                sx={{
                    position: "absolute",
                    width: "300px",
                    height: "300px",
                    borderRadius: "50%",
                    background: "radial-gradient(circle, rgba(245,158,11,0.1) 0%, transparent 70%)",
                    bottom: "-50px",
                    left: "-50px",
                    animation: "pulse 5s ease-in-out infinite",
                }}
            />

            <Card
                sx={{
                    width: "100%",
                    maxWidth: 420,
                    mx: 2,
                    borderRadius: 4,
                    background: "rgba(255,255,255,0.95)",
                    backdropFilter: "blur(20px)",
                    boxShadow: "0 25px 50px -12px rgba(0,0,0,0.4)",
                    overflow: "visible",
                    position: "relative",
                    animation: "slideUp 0.5s ease-out",
                    "@keyframes slideUp": {
                        from: { opacity: 0, transform: "translateY(30px)" },
                        to: { opacity: 1, transform: "translateY(0)" },
                    },
                }}
            >
                {/* Admin Icon Badge */}
                <Box
                    sx={{
                        position: "absolute",
                        top: -35,
                        left: "50%",
                        transform: "translateX(-50%)",
                        width: 70,
                        height: 70,
                        borderRadius: "50%",
                        background: "linear-gradient(135deg, #10b981 0%, #059669 100%)",
                        display: "flex",
                        alignItems: "center",
                        justifyContent: "center",
                        boxShadow: "0 10px 30px rgba(16,185,129,0.4)",
                    }}
                >
                    <AdminPanelSettings sx={{ fontSize: 36, color: "white" }} />
                </Box>

                <CardContent sx={{ pt: 6, pb: 4, px: 4 }}>
                    {/* Header */}
                    <Box sx={{ textAlign: "center", mb: 4 }}>
                        <Typography
                            variant="h4"
                            sx={{
                                fontWeight: 800,
                                background: "linear-gradient(135deg, #0f172a 0%, #334155 100%)",
                                backgroundClip: "text",
                                WebkitBackgroundClip: "text",
                                color: "transparent",
                                mb: 1,
                            }}
                        >
                            Admin Panel
                        </Typography>
                        <Typography variant="body2" color="text.secondary">
                            Đăng nhập để quản lý hệ thống
                        </Typography>
                    </Box>

                    {/* Error Alert */}
                    {error && (
                        <Alert
                            severity="error"
                            sx={{
                                mb: 3,
                                borderRadius: 2,
                                animation: "shake 0.5s ease-in-out",
                                "@keyframes shake": {
                                    "0%, 100%": { transform: "translateX(0)" },
                                    "25%": { transform: "translateX(-5px)" },
                                    "75%": { transform: "translateX(5px)" },
                                },
                            }}
                        >
                            {error}
                        </Alert>
                    )}

                    {/* Login Form */}
                    <form onSubmit={handleSubmit}>
                        <TextField
                            fullWidth
                            label="Email"
                            type="email"
                            value={email}
                            onChange={(e) => setEmail(e.target.value)}
                            required
                            sx={{
                                mb: 2.5,
                                "& .MuiOutlinedInput-root": {
                                    borderRadius: 2,
                                    "&:hover fieldset": {
                                        borderColor: "#10b981",
                                    },
                                    "&.Mui-focused fieldset": {
                                        borderColor: "#10b981",
                                    },
                                },
                                "& .MuiInputLabel-root.Mui-focused": {
                                    color: "#10b981",
                                },
                            }}
                        />

                        <TextField
                            fullWidth
                            label="Mật khẩu"
                            type={showPassword ? "text" : "password"}
                            value={password}
                            onChange={(e) => setPassword(e.target.value)}
                            required
                            InputProps={{
                                endAdornment: (
                                    <InputAdornment position="end">
                                        <IconButton
                                            onClick={() => setShowPassword(!showPassword)}
                                            edge="end"
                                        >
                                            {showPassword ? <VisibilityOff /> : <Visibility />}
                                        </IconButton>
                                    </InputAdornment>
                                ),
                            }}
                            sx={{
                                mb: 3,
                                "& .MuiOutlinedInput-root": {
                                    borderRadius: 2,
                                    "&:hover fieldset": {
                                        borderColor: "#10b981",
                                    },
                                    "&.Mui-focused fieldset": {
                                        borderColor: "#10b981",
                                    },
                                },
                                "& .MuiInputLabel-root.Mui-focused": {
                                    color: "#10b981",
                                },
                            }}
                        />

                        <Button
                            type="submit"
                            fullWidth
                            variant="contained"
                            disabled={loading}
                            sx={{
                                py: 1.5,
                                borderRadius: 2,
                                fontSize: "1rem",
                                fontWeight: 600,
                                textTransform: "none",
                                background: "linear-gradient(135deg, #10b981 0%, #059669 100%)",
                                boxShadow: "0 4px 15px rgba(16,185,129,0.3)",
                                transition: "all 0.3s ease",
                                "&:hover": {
                                    background: "linear-gradient(135deg, #059669 0%, #047857 100%)",
                                    boxShadow: "0 6px 20px rgba(16,185,129,0.4)",
                                    transform: "translateY(-2px)",
                                },
                                "&:disabled": {
                                    background: "#94a3b8",
                                },
                            }}
                        >
                            {loading ? (
                                <CircularProgress size={24} sx={{ color: "white" }} />
                            ) : (
                                "Đăng nhập"
                            )}
                        </Button>
                    </form>

                    {/* Footer Note */}
                    <Box sx={{ mt: 3, textAlign: "center" }}>
                        <Typography variant="caption" color="text.secondary">
                            ⚠️ Chỉ dành cho quản trị viên có quyền ADMIN
                        </Typography>
                    </Box>
                </CardContent>
            </Card>

            {/* Version Info */}
            <Typography
                variant="caption"
                sx={{
                    position: "absolute",
                    bottom: 20,
                    color: "rgba(255,255,255,0.5)",
                }}
            >
                Admin Panel v1.0 © 2026
            </Typography>
        </Box>
    );
};

export default LoginPage;
