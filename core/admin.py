from django.contrib import admin

# Register your models here.
from .models import ContactMessages, PageElement, Skills, Projects, FooterSocialNetworks, SocialNetworks, resumeLink

@admin.register(ContactMessages)
class ContactMessagesAdmin(admin.ModelAdmin):
    list_display = ('name', 'email', 'phone', 'date', 'message')
    ordering = ('-date',)

@admin.register(PageElement)
class PageElementAdmin(admin.ModelAdmin):
    list_display = ('name', 'heroCity', 'Email')

@admin.register(Skills)
class SkillsAdmin(admin.ModelAdmin):
    list_display = ('slillName', 'skillLevel', 'skillTopStatus')

@admin.register(Projects)
class ProjectsAdmin(admin.ModelAdmin):
    list_display = ('projectName', 'projectTools')

@admin.register(FooterSocialNetworks)
class FooterSocialNetworksAdmin(admin.ModelAdmin):
    list_display = ('name', 'link')


@admin.register(SocialNetworks)
class SocialNetworksAdmin(admin.ModelAdmin):
    list_display = ('name', 'Link')

@admin.register(resumeLink)
class ResumeLinkAdmin(admin.ModelAdmin):
    list_display = ('id', 'Link')