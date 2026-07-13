import { useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '@/providers/AuthProvider';
import { isAdmin, isOffice, isPendingOffice } from '@/lib/roles';
import { PATHS } from '@/routes/paths';
import { LoadingSpinner } from '@/components/common/LoadingSpinner';

export default function AuthCallbackPage() {
  const { isLoading, isAuthenticated, profile } = useAuth();
  const navigate = useNavigate();

  useEffect(() => {
    if (isLoading) return;

    if (isAuthenticated && profile) {
      if (isAdmin(profile)) navigate(PATHS.adminDashboard, { replace: true });
      else if (isOffice(profile)) navigate(PATHS.officeDashboard, { replace: true });
      else if (isPendingOffice(profile)) navigate(PATHS.officeApplicationStatus, { replace: true });
      else navigate(PATHS.home, { replace: true });
    } else {
      navigate(PATHS.login, { replace: true });
    }
  }, [isLoading, isAuthenticated, profile, navigate]);

  return <LoadingSpinner fullScreen />;
}
