import React from "react";
import { createBrowserRouter, Outlet } from "react-router";
import { Home } from "./pages/Home";
import { Game } from "./pages/Game";
import { useTheme } from "./theme";
import { cn } from "./components/ui";

function Layout() {
  const { theme } = useTheme();
  
  // Light theme: warm muted lavender-gray + mist blue + cream, never pure white.
  // Avoids retinal fatigue during long puzzle sessions.
  const bgStyle = theme === 'dark'
    ? { background: 'radial-gradient(circle at 50% 0%, #17153B 0%, #080A1A 50%, #030408 100%)' }
    : { background: 'radial-gradient(circle at 50% 0%, #F7F4ED 0%, #F2EEE6 55%, #ECE7DC 100%)' };

  return (
    <div
      className="min-h-screen text-slate-700 dark:text-slate-200 selection:bg-cyan-500/30 flex flex-col font-['Outfit',sans-serif] relative overflow-hidden transition-[background,color] duration-700 ease-out"
      style={bgStyle}
    >
      <div className={cn("absolute top-[-20%] left-[-10%] w-[50vw] h-[50vw] rounded-full blur-[140px] pointer-events-none z-0 transition-colors duration-700", theme === 'dark' ? "bg-indigo-900/10" : "bg-[#E5DDC9]/40")} />
      <div className={cn("absolute bottom-[-20%] right-[-10%] w-[40vw] h-[40vw] rounded-full blur-[120px] pointer-events-none z-0 transition-colors duration-700", theme === 'dark' ? "bg-cyan-900/10" : "bg-[#D9DCE6]/45")} />
      <div className={cn("absolute top-[40%] left-[60%] w-[28vw] h-[28vw] rounded-full blur-[140px] pointer-events-none z-0 transition-colors duration-700", theme === 'dark' ? "bg-transparent" : "bg-[#EFE6D2]/40")} />
      
      <Outlet />
    </div>
  );
}

export const router = createBrowserRouter([
  {
    path: "/",
    Component: Layout,
    children: [
      { index: true, Component: Home },
      { path: "play", Component: Game },
    ],
  },
]);
