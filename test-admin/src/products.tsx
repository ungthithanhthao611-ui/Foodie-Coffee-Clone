import {
    List,
    Datagrid,
    TextField,
    NumberField,
    Edit,
    Create,
    TabbedForm,
    FormTab,
    TextInput,
    NumberInput,
    EditButton,
    DeleteButton,
    ReferenceInput,
    SelectInput,
    ReferenceField,
    FunctionField,
    ImageInput,
    ImageField,
    required
} from "react-admin";
import { Grid, Box, Typography } from '@mui/material';

const IMAGE_BASE_URL = "http://localhost:8080/images/";

// --- 1. Giao diện Danh sách sản phẩm (Product List) ---
export const ProductList = () => (
    <List
        perPage={10}
        sort={{ field: 'id', order: 'DESC' }}
        sx={{
            '& .RaList-main': { borderRadius: 3, boxShadow: '0 4px 12px rgba(0,0,0,0.05)' }
        }}
    >
        <Datagrid rowClick="edit">
            <TextField source="id" label="ID" sx={{ fontWeight: 'bold' }} />

            <FunctionField
                label="Hình ảnh"
                render={(record: any) => (
                    <Box
                        component="img"
                        src={`${IMAGE_BASE_URL}${record.photo}`}
                        alt={record.title}
                        sx={{
                            width: 50,
                            height: 50,
                            objectFit: 'cover',
                            borderRadius: 2,
                            border: '1px solid #eee'
                        }}
                        onError={(e: any) => { e.target.src = "https://via.placeholder.com/50?text=No+Img" }}
                    />
                )}
            />

            <TextField source="title" label="Tên sản phẩm" sx={{ fontWeight: '600', color: '#2c3e50' }} />

            <ReferenceField source="categoryId" reference="categories" label="Danh mục">
                <TextField source="name" sx={{
                    bgcolor: '#e0f2fe',
                    color: '#0284c7',
                    px: 1.5,
                    py: 0.5,
                    borderRadius: 4,
                    fontSize: '0.75rem',
                    fontWeight: 700
                }} />
            </ReferenceField>

            <NumberField source="price" label="Giá gốc" options={{ style: 'currency', currency: 'VND' }} />

            <NumberField
                source="price_root"
                label="Giá Sale"
                options={{ style: 'currency', currency: 'VND' }}
                sx={{ color: '#d32f2f', fontWeight: 'bold' }}
            />

            <NumberField source="qty" label="Tồn kho" />

            <EditButton sx={{ color: '#64748b' }} />
            <DeleteButton sx={{ color: '#ef4444' }} />
        </Datagrid>
    </List>
);

// --- 2. Giao diện Chỉnh sửa sản phẩm (Product Edit) ---
export const ProductEdit = () => (
    <Edit mutationMode="pessimistic" sx={{ '& .RaEdit-card': { borderRadius: 3 } }}>
        <TabbedForm syncWithLocation={false}>
            <FormTab label="Thông tin chung" icon={<Box component="span" sx={{ fontSize: 20 }}>📝</Box>}>
                <Grid container spacing={3}>
                    <Grid item xs={12} md={8} component="div">
                        <TextInput source="title" label="Tên sản phẩm" fullWidth validate={required()} variant="outlined" />
                        <TextInput source="slug" label="Slug (URL)" fullWidth variant="outlined" helperText="Đường dẫn thân thiện cho SEO" />
                        <TextInput source="description" label="Mô tả chi tiết" fullWidth multiline rows={6} variant="outlined" />
                    </Grid>
                    <Grid item xs={12} md={4} component="div">
                        <Box sx={{ p: 2, border: '1px solid #e2e8f0', borderRadius: 2, bgcolor: '#f8fafc' }}>
                            <TextInput source="id" disabled label="ID Sản phẩm" fullWidth variant="outlined" sx={{ mb: 2 }} />
                            <ReferenceInput source="categoryId" reference="categories">
                                <SelectInput optionText="name" label="Danh mục" fullWidth validate={required()} variant="outlined" />
                            </ReferenceInput>
                        </Box>
                    </Grid>
                </Grid>
            </FormTab>

            <FormTab label="Giá & Kho" icon={<Box component="span" sx={{ fontSize: 20 }}>💰</Box>}>
                <Box sx={{ maxWidth: 600 }}>
                    <Grid container spacing={3}>
                        <Grid item xs={12} md={6} component="div">
                            <NumberInput source="price" label="Giá niêm yết (Gốc)" fullWidth validate={required()} />
                        </Grid>
                        <Grid item xs={12} md={6} component="div">
                            <NumberInput source="price_root" label="Giá bán (Sale)" fullWidth />
                        </Grid>
                        <Grid item xs={12} component="div">
                            <NumberInput source="qty" label="Số lượng tồn kho" fullWidth validate={required()} min={0} />
                        </Grid>
                    </Grid>
                </Box>
            </FormTab>

            <FormTab label="Hình ảnh" icon={<Box component="span" sx={{ fontSize: 20 }}>🖼️</Box>}>
                <Grid container spacing={3}>
                    <Grid item xs={12} md={6} component="div">
                        <Typography variant="subtitle1" sx={{ mb: 2, fontWeight: 600 }}>Ảnh hiện tại</Typography>
                        <FunctionField
                            render={(record: any) => (
                                <Box
                                    component="img"
                                    src={`${IMAGE_BASE_URL}${record.photo}`}
                                    sx={{
                                        maxWidth: '100%',
                                        maxHeight: 300,
                                        borderRadius: 2,
                                        boxShadow: '0 4px 6px -1px rgba(0,0,0,0.1)',
                                        border: '1px solid #e2e8f0'
                                    }}
                                    onError={(e: any) => { e.target.src = "https://via.placeholder.com/300?text=No+Image" }}
                                />
                            )}
                        />
                        <TextInput source="photo" label="Tên file ảnh (Database)" fullWidth sx={{ mt: 2 }} disabled />
                    </Grid>
                    <Grid item xs={12} md={6} component="div">
                        <Typography variant="subtitle1" sx={{ mb: 2, fontWeight: 600 }}>Cập nhật ảnh mới (Nếu cần)</Typography>
                        <TextInput source="photo" label="Nhập tên file ảnh thủ công (Tạm thời)" fullWidth helperText="Hệ thống upload đang được nâng cấp" />
                    </Grid>
                </Grid>
            </FormTab>
        </TabbedForm>
    </Edit>
);

// --- 3. Giao diện Tạo mới sản phẩm (Product Create) ---
export const ProductCreate = () => (
    <Create redirect="list" sx={{ '& .RaCreate-card': { borderRadius: 3 } }}>
        <TabbedForm syncWithLocation={false}>
            <FormTab label="Thông tin cơ bản" icon={<Box component="span" sx={{ fontSize: 20 }}>✨</Box>}>
                <Grid container spacing={3}>
                    <Grid item xs={12} md={8} component="div">
                        <TextInput source="title" label="Tên sản phẩm" fullWidth validate={required()} variant="outlined" />
                        <TextInput source="slug" label="Slug (URL)" fullWidth variant="outlined" />
                        <TextInput source="description" label="Mô tả" fullWidth multiline rows={4} variant="outlined" />
                    </Grid>
                    <Grid item xs={12} md={4} component="div">
                        <ReferenceInput source="categoryId" reference="categories">
                            <SelectInput optionText="name" label="Danh mục" fullWidth validate={required()} variant="outlined" />
                        </ReferenceInput>
                    </Grid>
                </Grid>
            </FormTab>

            <FormTab label="Thiết lập giá & Kho" icon={<Box component="span" sx={{ fontSize: 20 }}>💲</Box>}>
                <Grid container spacing={3} sx={{ maxWidth: 800 }}>
                    <Grid item xs={12} md={4} component="div">
                        <NumberInput source="price" label="Giá gốc" fullWidth validate={required()} variant="outlined" />
                    </Grid>
                    <Grid item xs={12} md={4} component="div">
                        <NumberInput source="price_root" label="Giá Sale" fullWidth defaultValue={0} variant="outlined" />
                    </Grid>
                    <Grid item xs={12} md={4} component="div">
                        <NumberInput source="qty" label="Tồn kho ban đầu" fullWidth defaultValue={10} validate={required()} variant="outlined" />
                    </Grid>
                </Grid>
            </FormTab>

            <FormTab label="Upload Ảnh" icon={<Box component="span" sx={{ fontSize: 20 }}>📸</Box>}>
                <ImageInput source="image" label="Kéo thả ảnh vào đây hoặc click để chọn" accept="image/*" placeholder={<p>Thả ảnh sản phẩm vào đây</p>}>
                    <ImageField source="src" title="title" />
                </ImageInput>
            </FormTab>
        </TabbedForm>
    </Create>
);