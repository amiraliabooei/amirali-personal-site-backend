from django.contrib import admin

# Register your models here.
from .models import ContactMessages, PageElement, Skills, Projects, FooterSocialNetworks

@admin.register(ContactMessages)
class ContactMessagesAdmin(admin.ModelAdmin):
    list_display = ('name', 'email', 'phone', 'date')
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