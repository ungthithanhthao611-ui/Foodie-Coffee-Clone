import React, { useState, useEffect } from 'react';
import { Card, CardContent, Grid, Typography, Box, Paper, Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip } from '@mui/material';
import { useDataProvider } from 'react-admin';
import ShoppingBagIcon from '@mui/icons-material/ShoppingBag';
import PeopleIcon from '@mui/icons-material/People';
import MonetizationOnIcon from '@mui/icons-material/MonetizationOn';
import InventoryIcon from '@mui/icons-material/Inventory';

const Dashboard = () => {
    const [stats, setStats] = useState<any>(null);
    const dataProvider = useDataProvider();

    useEffect(() => {
        const fetchStats = async () => {
            try {
                // DashboardController provides /api/dashboard/stats
                // We can use a custom request via dataProvider or fetch
                const response = await fetch('http://localhost:8080/api/dashboard/stats');
                const data = await response.json();
                setStats(data);
            } catch (error) {
                console.error("Error fetching stats:", error);
            }
        };
        fetchStats();
    }, []);

    if (!stats) return null;

    const statCards = [
        { title: 'Tổng Doanh Thu', value: `${stats.revenue?.toLocaleString()}đ`, icon: <MonetizationOnIcon sx={{ fontSize: 40, color: '#2ecc71' }} />, color: '#e8f5e9' },
        { title: 'Tổng Đơn Hàng', value: stats.orders, icon: <ShoppingBagIcon sx={{ fontSize: 40, color: '#3498db' }} />, color: '#e3f2fd' },
        { title: 'Sản Phẩm', value: stats.products, icon: <InventoryIcon sx={{ fontSize: 40, color: '#f1c40f' }} />, color: '#fffde7' },
        { title: 'Khách Hàng', value: stats.users, icon: <PeopleIcon sx={{ fontSize: 40, color: '#9b59b6' }} />, color: '#f3e5f5' },
    ];

    return (
        <Box sx={{ mt: 2 }}>
            <Typography variant="h5" gutterBottom sx={{ fontWeight: 'bold', mb: 3 }}>
                Tổng quan hệ thống
            </Typography>

            <Grid container spacing={3}>
                {statCards.map((card, index) => (
                    <Grid item xs={12} sm={6} md={3} key={index}>
                        <Card sx={{ borderRadius: 4, boxShadow: '0 4px 20px rgba(0,0,0,0.05)', bgcolor: card.color }}>
                            <CardContent sx={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
                                <Box>
                                    <Typography color="textSecondary" variant="subtitle2" gutterBottom>
                                        {card.title}
                                    </Typography>
                                    <Typography variant="h5" sx={{ fontWeight: 800 }}>
                                        {card.value}
                                    </Typography>
                                </Box>
                                <Box sx={{ opacity: 0.8 }}>
                                    {card.icon}
                                </Box>
                            </CardContent>
                        </Card>
                    </Grid>
                ))}
            </Grid>

            <Box sx={{ mt: 5 }}>
                <Typography variant="h6" gutterBottom sx={{ fontWeight: 'bold' }}>
                    📦 Đơn hàng mới nhất
                </Typography>
                <TableContainer component={Paper} sx={{ borderRadius: 4, mt: 2 }}>
                    <Table>
                        <TableHead sx={{ bgcolor: '#f8fafc' }}>
                            <TableRow>
                                <TableCell sx={{ fontWeight: 'bold' }}>Mã ĐH</TableCell>
                                <TableCell sx={{ fontWeight: 'bold' }}>Khách hàng</TableCell>
                                <TableCell sx={{ fontWeight: 'bold' }}>Tổng tiền</TableCell>
                                <TableCell sx={{ fontWeight: 'bold' }}>Trạng thái</TableCell>
                                <TableCell sx={{ fontWeight: 'bold' }}>Ngày đặt</TableCell>
                            </TableRow>
                        </TableHead>
                        <TableBody>
                            {stats.recentOrders?.map((order: any) => (
                                <TableRow key={order.order_id} hover>
                                    <TableCell>#{order.order_id}</TableCell>
                                    <TableCell>{order.customer_name}</TableCell>
                                    <TableCell>{order.total_amount?.toLocaleString()}đ</TableCell>
                                    <TableCell>
                                        <Chip
                                            label={order.order_status}
                                            size="small"
                                            color={order.order_status === 'COMPLETED' ? 'success' : 'primary'}
                                            sx={{ fontWeight: 'bold' }}
                                        />
                                    </TableCell>
                                    <TableCell>{new Date(order.created_at).toLocaleDateString('vi-VN')}</TableCell>
                                </TableRow>
                            ))}
                        </TableBody>
                    </Table>
                </TableContainer>
            </Box>
        </Box>
    );
};

export default Dashboard;
