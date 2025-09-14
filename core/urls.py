"""
URL configuration for myprofile project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import (
    ContactMessagesViewSet, PageElementViewSet, SkillsViewSet,
    ProjectsViewSet, FooterSocialNetworksViewSet, SocialNetworksViewSet,
ResumeLinkViewSet
)

urlpatterns = [
    path('admin/', admin.site.urls),
]


router = DefaultRouter()
router.register(r'contact', ContactMessagesViewSet)
router.register(r'page-elements', PageElementViewSet)
router.register(r'skills', SkillsViewSet)
router.register(r'projects', ProjectsViewSet)
router.register(r'footer-socials', FooterSocialNetworksViewSet)
router.register(r'socials', SocialNetworksViewSet)
router.register(r'resume', ResumeLinkViewSet)

urlpatterns = [
    path('api/', include(router.urls)),
]