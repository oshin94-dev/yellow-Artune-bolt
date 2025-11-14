import Sidebar from "@/components/dashboard/Sidebar";
import DashboardHeader from "@/components/dashboard/DashboardHeader";
import UpcomingEvents from "@/components/dashboard/UpcomingEvents";
import QuickActions from "@/components/dashboard/QuickActions";
import RecentMessages from "@/components/dashboard/RecentMessages";
import AnalyticsSnapshot from "@/components/dashboard/AnalyticsSnapshot";
import SetupChecklist from "@/components/SetupChecklist";
import OnboardingTutorial from "@/components/onboarding/OnboardingTutorial";
import { useOnboarding } from "@/hooks/useOnboarding";

const ArtistDashboard = () => {
  const { showOnboarding, completeOnboarding, skipOnboarding } = useOnboarding();
  // Mock data - replace with real API calls
  const artistData = {
    firstName: "Alex",
    totalEarnings: "$12,500",
    upcomingBookingsCount: 8,
    avgRating: 4.8,
    profileViews: 1234,
    trends: {
      earnings: 12,
      bookings: 8,
      rating: 2,
      views: 18
    }
  };

  const checklistItems = [
    {
      id: "bio",
      title: "Add detailed bio",
      description: "Tell clients about your unique style and experience",
      completed: false,
      action: "Add Bio"
    },
    {
      id: "portfolio",
      title: "Upload portfolio media",
      description: "Add photos and videos of past performances",
      completed: false,
      action: "Upload"
    },
    {
      id: "availability",
      title: "Set availability",
      description: "Keep your calendar updated for bookings",
      completed: true
    },
    {
      id: "payment",
      title: "Connect payment method",
      description: "Set up secure payment to receive earnings",
      completed: false,
      action: "Connect"
    },
    {
      id: "verification",
      title: "Complete verification",
      description: "Get your profile verified for better visibility",
      completed: false,
      action: "Verify"
    }
  ];

  const completionPercentage = 40; // Bronze level

  return (
    <div className="flex min-h-screen bg-background">
      <OnboardingTutorial 
        open={showOnboarding}
        onComplete={completeOnboarding}
        onSkip={skipOnboarding}
        dashboardType="artist"
      />
      <Sidebar />
      
      <div className="flex-1 flex flex-col min-w-0">
        <main className="flex-1 overflow-auto">
          <div className="flex flex-col lg:flex-row min-h-full">
            {/* Main Content Area */}
            <div className="flex-1 p-6 lg:p-8 min-w-0">
              <DashboardHeader artist={artistData} />
              <UpcomingEvents />
            </div>
            
            {/* Right Context Panel */}
            <div className="w-full lg:w-80 xl:w-96 border-t lg:border-t-0 lg:border-l border-border/50 p-6 space-y-6 bg-[#0A0A0F]">
              <SetupChecklist 
                completionPercentage={completionPercentage}
                items={checklistItems}
              />
              <QuickActions />
              <RecentMessages />
              <AnalyticsSnapshot />
            </div>
          </div>
        </main>
      </div>
    </div>
  );
};

export default ArtistDashboard;
