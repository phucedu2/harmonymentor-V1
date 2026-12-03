// [BV] File này: bản đồ đường dẫn (route) của web: trang công khai, khu học /app, khu quản trị /admin.
// [BV] Ai gọi: main.tsx; React Router đọc URL rồi chọn trang.
// [BV] Vào → ra: URL trên thanh địa chỉ → component trang tương ứng.
// [BV] Thầy hỏi "lazy là gì?" → mỗi trang tải khi mở (tách gói), trang chủ mở nhanh hơn.
import { lazy } from "react";
import { createBrowserRouter, RouterProvider } from "react-router";
import { RequireAdmin, RequireAuth } from "./auth/guards";
import AppLayout from "./components/layout/AppLayout";
import PublicLayout from "./components/layout/PublicLayout";
import HomePage from "./pages/public/HomePage";

// Tách bundle theo route (docs/giai-doan/phase-A/PHASE_A_PLAN.md mục 3): trang chủ tải ngay, phần còn lại tải khi mở.
const LoginPage = lazy(() => import("./pages/public/LoginPage"));
const RegisterPage = lazy(() => import("./pages/public/RegisterPage"));
const ForgotPasswordPage = lazy(() => import("./pages/public/ForgotPasswordPage"));
const ResetPasswordPage = lazy(() => import("./pages/public/ResetPasswordPage"));
const VerifyEmailPage = lazy(() => import("./pages/public/VerifyEmailPage"));
const DashboardPage = lazy(() => import("./pages/Dashboard"));
const LearnPage = lazy(() => import("./pages/Learn"));
const PracticePage = lazy(() => import("./pages/Practice"));
const ProgressPage = lazy(() => import("./pages/Progress"));
const CompositionLabPage = lazy(() => import("./pages/app/CompositionLabPage"));
const ProfilePage = lazy(() => import("./pages/app/ProfilePage"));
const PlacementPage = lazy(() => import("./pages/app/PlacementPage"));
const QuizPage = lazy(() => import("./pages/app/QuizPage"));
const AdminHomePage = lazy(() => import("./pages/app/AdminHomePage"));
const NotFoundPage = lazy(() => import("./pages/NotFoundPage"));

const router = createBrowserRouter([
  {
    element: <PublicLayout />,
    children: [
      { index: true, element: <HomePage /> },
      { path: "dang-nhap", element: <LoginPage /> },
      { path: "dang-ky", element: <RegisterPage /> },
      { path: "quen-mat-khau", element: <ForgotPasswordPage /> },
      { path: "dat-lai-mat-khau", element: <ResetPasswordPage /> },
      { path: "xac-minh-email", element: <VerifyEmailPage /> },
      { path: "*", element: <NotFoundPage /> },
    ],
  },
  {
    // [BV] /app/*: bọc RequireAuth → phải đăng nhập.
    path: "app",
    element: <RequireAuth><AppLayout /></RequireAuth>,
    children: [
      { index: true, element: <DashboardPage /> },
      { path: "hoc", element: <LearnPage /> },
      { path: "luyen-tap", element: <PracticePage /> },
      { path: "tien-do", element: <ProgressPage /> },
      { path: "quiz", element: <QuizPage /> },
      { path: "composition", element: <CompositionLabPage /> },
      { path: "ho-so", element: <ProfilePage /> },
      { path: "kiem-tra-dau-vao", element: <PlacementPage /> },
    ],
  },
  {
    // [BV] /admin: RequireAuth + RequireAdmin → phải là admin (backend vẫn tự kiểm 403).
    path: "admin",
    element: <RequireAuth><AppLayout /></RequireAuth>,
    children: [{ index: true, element: <RequireAdmin><AdminHomePage /></RequireAdmin> }],
  },
]);

export default function App() {
  return <RouterProvider router={router} />;
}
