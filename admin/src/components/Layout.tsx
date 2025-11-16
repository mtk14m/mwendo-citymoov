import { Outlet, useNavigate, useLocation } from 'react-router-dom';
import { useAuth } from '../contexts/AuthContext';
import MwendoLogo from './MwendoLogo';
import Icon from './ui/Icon';
import { cn } from '../lib/cn';

const menuItems = [
  { text: 'Tableau de bord', icon: 'dashboard', path: '/' },
  { text: 'Utilisateurs', icon: 'users', path: '/users' },
  { text: 'Conducteurs', icon: 'user', path: '/drivers' },
  { text: 'Courses', icon: 'car', path: '/rides' },
  { text: 'Paiements', icon: 'credit-card', path: '/payments' },
];

export default function Layout() {
  const navigate = useNavigate();
  const location = useLocation();
  const { logout } = useAuth();

  return (
    <div className="flex w-full min-h-screen bg-background">
      {/* AppBar */}
      <div className="fixed top-0 left-0 right-0 h-16 bg-primary text-white z-50 shadow-md">
        <div className="flex items-center h-full px-4">
          <MwendoLogo width={120} height={40} className="text-white" />
          <div className="ml-4 flex-1">
            <h1 className="text-lg font-semibold">CityMoov Admin</h1>
          </div>
        </div>
      </div>

      {/* Sidebar */}
      <aside className="fixed top-16 left-0 h-[calc(100vh-4rem)] w-60 bg-white border-r border-border shadow-sm">
        <nav className="p-4 space-y-2">
          {menuItems.map((item) => {
            const isActive = location.pathname === item.path;
            return (
              <button
                key={item.text}
                onClick={() => navigate(item.path)}
                className={cn(
                  'w-full flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium transition-colors',
                  isActive
                    ? 'bg-primary text-white'
                    : 'text-gray-700 hover:bg-gray-100'
                )}
              >
                <Icon name={item.icon} size="sm" />
                <span>{item.text}</span>
              </button>
            );
          })}
        </nav>
        <div className="absolute bottom-0 left-0 right-0 p-4 border-t border-border">
          <button
            onClick={logout}
            className="w-full flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-100 transition-colors"
          >
            <Icon name="logout" size="sm" />
            <span>Déconnexion</span>
          </button>
        </div>
      </aside>

      {/* Main Content */}
      <main className="flex-1 ml-60 pt-16">
        <div className="p-6">
          <Outlet />
        </div>
      </main>
    </div>
  );
}
