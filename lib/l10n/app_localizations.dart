// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @button_add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get button_add;

  /// No description provided for @button_add_new_line.
  ///
  /// In en, this message translates to:
  /// **'Add new line'**
  String get button_add_new_line;

  /// No description provided for @button_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get button_save;

  /// No description provided for @button_apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get button_apply;

  /// No description provided for @button_help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get button_help;

  /// No description provided for @feedback_save_success.
  ///
  /// In en, this message translates to:
  /// **'Changes saved successfully'**
  String get feedback_save_success;

  /// No description provided for @button_download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get button_download;

  /// No description provided for @button_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get button_back;

  /// No description provided for @button_ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get button_ok;

  /// No description provided for @button_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get button_yes;

  /// No description provided for @button_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get button_cancel;

  /// No description provided for @auth_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get auth_sign_in;

  /// No description provided for @auth_sign_out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get auth_sign_out;

  /// No description provided for @auth_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get auth_retry;

  /// No description provided for @auth_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get auth_account;

  /// No description provided for @auth_signed_in.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get auth_signed_in;

  /// No description provided for @auth_no_roles.
  ///
  /// In en, this message translates to:
  /// **'No roles granted'**
  String get auth_no_roles;

  /// No description provided for @auth_roles_more.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String auth_roles_more(int count);

  /// No description provided for @auth_sign_in_required.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue.'**
  String get auth_sign_in_required;

  /// No description provided for @auth_session_expired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again to continue.'**
  String get auth_session_expired;

  /// No description provided for @auth_provider_unavailable.
  ///
  /// In en, this message translates to:
  /// **'The identity provider could not be reached. Check the deployment configuration, then try again.'**
  String get auth_provider_unavailable;

  /// No description provided for @deferred_load_failed.
  ///
  /// In en, this message translates to:
  /// **'This page could not be loaded. Check your connection, then try again.'**
  String get deferred_load_failed;

  /// No description provided for @deferred_load_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get deferred_load_retry;

  /// No description provided for @delete_dialog_first_line.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete '**
  String get delete_dialog_first_line;

  /// No description provided for @delete_dialog_entry.
  ///
  /// In en, this message translates to:
  /// **'?'**
  String get delete_dialog_entry;

  /// No description provided for @delete_dialog_irreversible.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get delete_dialog_irreversible;

  /// No description provided for @delete_dialog_type_name_before.
  ///
  /// In en, this message translates to:
  /// **'To confirm, type \"'**
  String get delete_dialog_type_name_before;

  /// No description provided for @delete_dialog_type_name_after.
  ///
  /// In en, this message translates to:
  /// **'\" in the box below'**
  String get delete_dialog_type_name_after;

  /// No description provided for @delete_dialog_related_font.
  ///
  /// In en, this message translates to:
  /// **'All characters that belong to this font will also be deleted.'**
  String get delete_dialog_related_font;

  /// No description provided for @delete_dialog_related_item.
  ///
  /// In en, this message translates to:
  /// **'All lore entries and enchantments that belong to this item will also be deleted.'**
  String get delete_dialog_related_item;

  /// No description provided for @delete_dialog_related_sound.
  ///
  /// In en, this message translates to:
  /// **'All sound files that belong to this event will also be deleted.'**
  String get delete_dialog_related_sound;

  /// No description provided for @dialog_attribute_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete attribute'**
  String get dialog_attribute_delete_title;

  /// No description provided for @dialog_font_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete font'**
  String get dialog_font_delete_title;

  /// No description provided for @dialog_item_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete item'**
  String get dialog_item_delete_title;

  /// No description provided for @dialog_advancement_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete advancement'**
  String get dialog_advancement_delete_title;

  /// No description provided for @dialog_sound_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete sound event'**
  String get dialog_sound_delete_title;

  /// No description provided for @dialog_expression_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete expression'**
  String get dialog_expression_delete_title;

  /// No description provided for @dialog_attribute_create.
  ///
  /// In en, this message translates to:
  /// **'Create attribute'**
  String get dialog_attribute_create;

  /// No description provided for @dialog_item_create.
  ///
  /// In en, this message translates to:
  /// **'Create new item'**
  String get dialog_item_create;

  /// No description provided for @dialog_item_group_change_title.
  ///
  /// In en, this message translates to:
  /// **'Group change'**
  String get dialog_item_group_change_title;

  /// No description provided for @dialog_item_group_change_header.
  ///
  /// In en, this message translates to:
  /// **'A change of the group will reset each selected enchantment'**
  String get dialog_item_group_change_header;

  /// No description provided for @dialog_item_group_change_confirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to proceed?'**
  String get dialog_item_group_change_confirm;

  /// No description provided for @dialog_item_enchantment_title.
  ///
  /// In en, this message translates to:
  /// **'Add a enchantment'**
  String get dialog_item_enchantment_title;

  /// No description provided for @dialog_item_enchantment.
  ///
  /// In en, this message translates to:
  /// **'Enchantment'**
  String get dialog_item_enchantment;

  /// No description provided for @dialog_item_enchantment_level_edit.
  ///
  /// In en, this message translates to:
  /// **'Update level'**
  String get dialog_item_enchantment_level_edit;

  /// No description provided for @dialog_item_enchantment_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete enchantment'**
  String get dialog_item_enchantment_delete_title;

  /// No description provided for @dialog_item_enchantment_delete_header.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this enchantment?'**
  String get dialog_item_enchantment_delete_header;

  /// No description provided for @dialog_item_enchantment_unsafe.
  ///
  /// In en, this message translates to:
  /// **'Unsafe'**
  String get dialog_item_enchantment_unsafe;

  /// No description provided for @dialog_item_enchantment_unsafe_hint.
  ///
  /// In en, this message translates to:
  /// **'Allows levels above the normal maximum of the enchantment'**
  String get dialog_item_enchantment_unsafe_hint;

  /// No description provided for @dialog_item_lore_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit lore'**
  String get dialog_item_lore_edit_title;

  /// No description provided for @dialog_item_lore_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete lore'**
  String get dialog_item_lore_delete_title;

  /// No description provided for @dialog_item_lore_delete_header.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this lore?'**
  String get dialog_item_lore_delete_header;

  /// No description provided for @lore_preview_title.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get lore_preview_title;

  /// No description provided for @lore_preview_more.
  ///
  /// In en, this message translates to:
  /// **'and {count} more lines'**
  String lore_preview_more(int count);

  /// No description provided for @tooltip_lore_drag.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get tooltip_lore_drag;

  /// No description provided for @lore_limit_reached.
  ///
  /// In en, this message translates to:
  /// **'An item can have at most {count} lore lines'**
  String lore_limit_reached(int count);

  /// No description provided for @dialog_font_create_title.
  ///
  /// In en, this message translates to:
  /// **'Create new font'**
  String get dialog_font_create_title;

  /// No description provided for @dialog_font_char_add.
  ///
  /// In en, this message translates to:
  /// **'Add character'**
  String get dialog_font_char_add;

  /// No description provided for @dialog_font_char_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit char'**
  String get dialog_font_char_edit;

  /// No description provided for @dialog_font_char_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete char'**
  String get dialog_font_char_delete;

  /// No description provided for @dialog_advancement_create.
  ///
  /// In en, this message translates to:
  /// **'Create new advancement'**
  String get dialog_advancement_create;

  /// No description provided for @action_notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get action_notes;

  /// No description provided for @notes_hint.
  ///
  /// In en, this message translates to:
  /// **'Internal notes for your team. The first line is shown in the overview.'**
  String get notes_hint;

  /// No description provided for @tab_general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get tab_general;

  /// No description provided for @tab_enchantments.
  ///
  /// In en, this message translates to:
  /// **'Enchantments'**
  String get tab_enchantments;

  /// No description provided for @tab_lore.
  ///
  /// In en, this message translates to:
  /// **'Lore'**
  String get tab_lore;

  /// No description provided for @tab_characters.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get tab_characters;

  /// No description provided for @tab_entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get tab_entries;

  /// No description provided for @tab_variables.
  ///
  /// In en, this message translates to:
  /// **'Variables'**
  String get tab_variables;

  /// No description provided for @card_material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get card_material;

  /// No description provided for @card_title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get card_title;

  /// No description provided for @card_frame_type.
  ///
  /// In en, this message translates to:
  /// **'Frame type'**
  String get card_frame_type;

  /// No description provided for @card_ascent.
  ///
  /// In en, this message translates to:
  /// **'Ascent'**
  String get card_ascent;

  /// No description provided for @card_height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get card_height;

  /// No description provided for @card_attribute_default_value.
  ///
  /// In en, this message translates to:
  /// **'Default value'**
  String get card_attribute_default_value;

  /// No description provided for @card_attribute_maximum_value.
  ///
  /// In en, this message translates to:
  /// **'Maximum value'**
  String get card_attribute_maximum_value;

  /// No description provided for @card_attribute_minimum_value.
  ///
  /// In en, this message translates to:
  /// **'Minimum value'**
  String get card_attribute_minimum_value;

  /// No description provided for @card_attribute_synced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get card_attribute_synced;

  /// No description provided for @card_attribute_translation_key.
  ///
  /// In en, this message translates to:
  /// **'Translation key'**
  String get card_attribute_translation_key;

  /// No description provided for @tooltip_attribute_synced.
  ///
  /// In en, this message translates to:
  /// **'Sends the value to the client'**
  String get tooltip_attribute_synced;

  /// No description provided for @card_font_provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get card_font_provider;

  /// No description provided for @card_font_texture.
  ///
  /// In en, this message translates to:
  /// **'Texture'**
  String get card_font_texture;

  /// No description provided for @card_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get card_description;

  /// No description provided for @card_advancement_parent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get card_advancement_parent;

  /// No description provided for @card_advancement_background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get card_advancement_background;

  /// No description provided for @card_advancement_x.
  ///
  /// In en, this message translates to:
  /// **'Position X'**
  String get card_advancement_x;

  /// No description provided for @card_advancement_y.
  ///
  /// In en, this message translates to:
  /// **'Position Y'**
  String get card_advancement_y;

  /// No description provided for @card_advancement_show_toast.
  ///
  /// In en, this message translates to:
  /// **'Show toast'**
  String get card_advancement_show_toast;

  /// No description provided for @card_advancement_announce_to_chat.
  ///
  /// In en, this message translates to:
  /// **'Announce to chat'**
  String get card_advancement_announce_to_chat;

  /// No description provided for @card_advancement_hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get card_advancement_hidden;

  /// No description provided for @advancement_parent_none.
  ///
  /// In en, this message translates to:
  /// **'None (root)'**
  String get advancement_parent_none;

  /// No description provided for @tooltip_advancement_parent.
  ///
  /// In en, this message translates to:
  /// **'A root advancement opens its own tab'**
  String get tooltip_advancement_parent;

  /// No description provided for @tooltip_advancement_background.
  ///
  /// In en, this message translates to:
  /// **'The background texture of the tab'**
  String get tooltip_advancement_background;

  /// No description provided for @advancement_hint_x.
  ///
  /// In en, this message translates to:
  /// **'The horizontal position in the advancement tree'**
  String get advancement_hint_x;

  /// No description provided for @advancement_hint_y.
  ///
  /// In en, this message translates to:
  /// **'The vertical position in the advancement tree'**
  String get advancement_hint_y;

  /// No description provided for @tooltip_advancement_hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden until the advancement is achieved'**
  String get tooltip_advancement_hidden;

  /// No description provided for @label_level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get label_level;

  /// No description provided for @item_level.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String item_level(int level);

  /// No description provided for @item_level_max.
  ///
  /// In en, this message translates to:
  /// **'Level {level} / {max}'**
  String item_level_max(int level, int max);

  /// No description provided for @tooltip_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get tooltip_delete;

  /// No description provided for @tooltip_sound_play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get tooltip_sound_play;

  /// No description provided for @tooltip_sound_stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get tooltip_sound_stop;

  /// No description provided for @tooltip_line_count.
  ///
  /// In en, this message translates to:
  /// **'Current line count'**
  String get tooltip_line_count;

  /// No description provided for @tooltip_item_group.
  ///
  /// In en, this message translates to:
  /// **'Change the group of an item'**
  String get tooltip_item_group;

  /// No description provided for @tooltip_item_enchantment_all_set.
  ///
  /// In en, this message translates to:
  /// **'All enchantments has been set for this group!'**
  String get tooltip_item_enchantment_all_set;

  /// No description provided for @empty_data_header.
  ///
  /// In en, this message translates to:
  /// **'No data selected'**
  String get empty_data_header;

  /// No description provided for @empty_data_subHeader.
  ///
  /// In en, this message translates to:
  /// **'Please create or selected a model'**
  String get empty_data_subHeader;

  /// No description provided for @empty_data_no_enchantments.
  ///
  /// In en, this message translates to:
  /// **'No enchantments added yet'**
  String get empty_data_no_enchantments;

  /// No description provided for @input_validation_material.
  ///
  /// In en, this message translates to:
  /// **'The material starts not with minecraft:'**
  String get input_validation_material;

  /// No description provided for @error_card_empty.
  ///
  /// In en, this message translates to:
  /// **'The value can\'t be empty'**
  String get error_card_empty;

  /// No description provided for @settings_section_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settings_section_account;

  /// No description provided for @settings_section_appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settings_section_appearance;

  /// No description provided for @settings_section_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settings_section_about;

  /// No description provided for @settings_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settings_reset;

  /// No description provided for @settings_account_signed_out.
  ///
  /// In en, this message translates to:
  /// **'No one is signed in.'**
  String get settings_account_signed_out;

  /// No description provided for @settings_theme_mode_title.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settings_theme_mode_title;

  /// No description provided for @settings_theme_mode_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Follow the system or fix the brightness'**
  String get settings_theme_mode_subtitle;

  /// No description provided for @settings_theme_mode_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settings_theme_mode_system;

  /// No description provided for @settings_theme_mode_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settings_theme_mode_light;

  /// No description provided for @settings_theme_mode_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settings_theme_mode_dark;

  /// No description provided for @settings_color_title.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get settings_color_title;

  /// No description provided for @settings_color_subtitle.
  ///
  /// In en, this message translates to:
  /// **'The base color of the app'**
  String get settings_color_subtitle;

  /// No description provided for @settings_color_blue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get settings_color_blue;

  /// No description provided for @settings_color_indigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get settings_color_indigo;

  /// No description provided for @settings_color_teal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get settings_color_teal;

  /// No description provided for @settings_color_green.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get settings_color_green;

  /// No description provided for @settings_color_amber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get settings_color_amber;

  /// No description provided for @settings_color_orange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get settings_color_orange;

  /// No description provided for @settings_color_red.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get settings_color_red;

  /// No description provided for @settings_color_pink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get settings_color_pink;

  /// No description provided for @settings_item_font_title.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get settings_item_font_title;

  /// No description provided for @settings_item_font_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the text size throughout the app'**
  String get settings_item_font_subtitle;

  /// No description provided for @settings_font_preview.
  ///
  /// In en, this message translates to:
  /// **'The quick brown fox jumps over the lazy dog.'**
  String get settings_font_preview;

  /// The font size of the app, as a percentage of the normal size
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String settings_font_scale_value(int percent);

  /// No description provided for @settings_accessibility_title.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get settings_accessibility_title;

  /// No description provided for @settings_misc_license_header.
  ///
  /// In en, this message translates to:
  /// **'Third-party software licenses'**
  String get settings_misc_license_header;

  /// No description provided for @settings_misc_license_body.
  ///
  /// In en, this message translates to:
  /// **'This application uses the following open-source libraries.'**
  String get settings_misc_license_body;

  /// No description provided for @settings_misc_version_header.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get settings_misc_version_header;

  /// No description provided for @settings_misc_version_body.
  ///
  /// In en, this message translates to:
  /// **'Currently installed version of Stelaris'**
  String get settings_misc_version_body;

  /// No description provided for @settings_about_issues_title.
  ///
  /// In en, this message translates to:
  /// **'Issues'**
  String get settings_about_issues_title;

  /// No description provided for @settings_about_issues_body.
  ///
  /// In en, this message translates to:
  /// **'Report a bug or suggest a feature'**
  String get settings_about_issues_body;

  /// No description provided for @settings_about_help_title.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get settings_about_help_title;

  /// No description provided for @settings_about_help_body.
  ///
  /// In en, this message translates to:
  /// **'Explore the wiki for assistance'**
  String get settings_about_help_body;

  /// {heart} is replaced by a heart icon.
  ///
  /// In en, this message translates to:
  /// **'© {year} Onelitefeather • Made with {heart} by the team'**
  String settings_end_tile_footer(String year, String heart);

  /// No description provided for @welcome_to_stelaris.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Stelaris'**
  String get welcome_to_stelaris;

  /// No description provided for @project_selection_title.
  ///
  /// In en, this message translates to:
  /// **'Select project'**
  String get project_selection_title;

  /// No description provided for @project_selection_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No projects found'**
  String get project_selection_empty_title;

  /// No description provided for @project_selection_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Get started by creating your first project.'**
  String get project_selection_empty_subtitle;

  /// No description provided for @project_selection_open_button.
  ///
  /// In en, this message translates to:
  /// **'Open project'**
  String get project_selection_open_button;

  /// No description provided for @project_selection_unavailable_title.
  ///
  /// In en, this message translates to:
  /// **'Server not reachable'**
  String get project_selection_unavailable_title;

  /// No description provided for @project_selection_unavailable_message.
  ///
  /// In en, this message translates to:
  /// **'Stelaris could not reach its server. Check that the backend is running, then try again.'**
  String get project_selection_unavailable_message;

  /// No description provided for @project_selection_unavailable_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get project_selection_unavailable_retry;

  /// No description provided for @project_selection_loading_label.
  ///
  /// In en, this message translates to:
  /// **'Loading projects'**
  String get project_selection_loading_label;

  /// No description provided for @project_selection_refresh_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh projects'**
  String get project_selection_refresh_tooltip;

  /// No description provided for @dialog_project_create_title.
  ///
  /// In en, this message translates to:
  /// **'Create new project'**
  String get dialog_project_create_title;

  /// No description provided for @dialog_project_display_name.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get dialog_project_display_name;

  /// No description provided for @dialog_project_key.
  ///
  /// In en, this message translates to:
  /// **'Key / Namespace'**
  String get dialog_project_key;

  /// No description provided for @dialog_project_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get dialog_project_description;

  /// No description provided for @dialog_project_url.
  ///
  /// In en, this message translates to:
  /// **'Project URL'**
  String get dialog_project_url;

  /// No description provided for @dialog_project_docu_url.
  ///
  /// In en, this message translates to:
  /// **'Documentation URL'**
  String get dialog_project_docu_url;

  /// No description provided for @dialog_project_labor.
  ///
  /// In en, this message translates to:
  /// **'Labor / Experimental'**
  String get dialog_project_labor;

  /// No description provided for @dialog_project_create_button.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get dialog_project_create_button;

  /// No description provided for @project_choice_title.
  ///
  /// In en, this message translates to:
  /// **'Active project'**
  String get project_choice_title;

  /// No description provided for @dialog_project_switch_title.
  ///
  /// In en, this message translates to:
  /// **'Switch project?'**
  String get dialog_project_switch_title;

  /// No description provided for @dialog_project_switch_hint.
  ///
  /// In en, this message translates to:
  /// **'Loaded items, fonts, advancements, attributes, sound events and expressions will be reset.'**
  String get dialog_project_switch_hint;

  /// No description provided for @dialog_project_switch_confirm.
  ///
  /// In en, this message translates to:
  /// **'Switch project'**
  String get dialog_project_switch_confirm;

  /// No description provided for @dialog_project_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit project'**
  String get dialog_project_edit_title;

  /// No description provided for @dialog_project_edit_button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get dialog_project_edit_button;

  /// No description provided for @dialog_project_key_readonly_hint.
  ///
  /// In en, this message translates to:
  /// **'Project key cannot be changed after creation'**
  String get dialog_project_key_readonly_hint;

  /// No description provided for @dialog_project_display_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. My Awesome Project'**
  String get dialog_project_display_name_hint;

  /// No description provided for @dialog_project_key_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. my_project'**
  String get dialog_project_key_hint;

  /// No description provided for @dialog_project_tab_project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get dialog_project_tab_project;

  /// No description provided for @dialog_project_tab_pack_meta.
  ///
  /// In en, this message translates to:
  /// **'Pack'**
  String get dialog_project_tab_pack_meta;

  /// No description provided for @pack_meta_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pack_meta_description;

  /// No description provided for @pack_meta_min_format_major.
  ///
  /// In en, this message translates to:
  /// **'Min format'**
  String get pack_meta_min_format_major;

  /// No description provided for @pack_meta_max_format_major.
  ///
  /// In en, this message translates to:
  /// **'Max format'**
  String get pack_meta_max_format_major;

  /// No description provided for @pack_meta_format_minor.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get pack_meta_format_minor;

  /// No description provided for @pack_meta_format_minor_any.
  ///
  /// In en, this message translates to:
  /// **'any'**
  String get pack_meta_format_minor_any;

  /// No description provided for @pack_meta_formats.
  ///
  /// In en, this message translates to:
  /// **'Supported formats'**
  String get pack_meta_formats;

  /// No description provided for @pack_meta_formats_hint.
  ///
  /// In en, this message translates to:
  /// **'An empty max minor allows any minor version.'**
  String get pack_meta_formats_hint;

  /// No description provided for @pack_icon_none.
  ///
  /// In en, this message translates to:
  /// **'No icon'**
  String get pack_icon_none;

  /// No description provided for @pack_icon_size.
  ///
  /// In en, this message translates to:
  /// **'{width} × {height} px'**
  String pack_icon_size(int width, int height);

  /// No description provided for @pack_icon_hint.
  ///
  /// In en, this message translates to:
  /// **'A square PNG of 16 × 16, 32 × 32, 64 × 64 … pixels'**
  String get pack_icon_hint;

  /// No description provided for @pack_icon_choose.
  ///
  /// In en, this message translates to:
  /// **'Choose icon'**
  String get pack_icon_choose;

  /// No description provided for @pack_icon_change.
  ///
  /// In en, this message translates to:
  /// **'Change icon'**
  String get pack_icon_change;

  /// No description provided for @pack_icon_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove icon'**
  String get pack_icon_remove;

  /// No description provided for @pack_icon_not_png.
  ///
  /// In en, this message translates to:
  /// **'The file is no PNG'**
  String get pack_icon_not_png;

  /// No description provided for @pack_icon_not_square.
  ///
  /// In en, this message translates to:
  /// **'The icon must be square'**
  String get pack_icon_not_square;

  /// No description provided for @pack_icon_not_power_of_two.
  ///
  /// In en, this message translates to:
  /// **'The size must be 16, 32, 64 … pixels'**
  String get pack_icon_not_power_of_two;

  /// No description provided for @pack_icon_too_small.
  ///
  /// In en, this message translates to:
  /// **'The icon must be at least 16 × 16 pixels'**
  String get pack_icon_too_small;

  /// The name the uploaded pack icon asset is shown by in the asset list.
  ///
  /// In en, this message translates to:
  /// **'Pack icon'**
  String get pack_icon_asset_name;

  /// No description provided for @project_created.
  ///
  /// In en, this message translates to:
  /// **'Project {name} created'**
  String project_created(String name);

  /// Snackbar action after creating a project, opens its pack tab.
  ///
  /// In en, this message translates to:
  /// **'Set up pack'**
  String get project_created_set_up_pack;

  /// No description provided for @pack_meta_load_failed.
  ///
  /// In en, this message translates to:
  /// **'The pack.mcmeta could not be loaded'**
  String get pack_meta_load_failed;

  /// No description provided for @pack_meta_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pack_meta_retry;

  /// No description provided for @validation_pack_meta_description_required.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get validation_pack_meta_description_required;

  /// No description provided for @validation_pack_meta_format_required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get validation_pack_meta_format_required;

  /// No description provided for @validation_pack_meta_format_number.
  ///
  /// In en, this message translates to:
  /// **'Not a number ≥ 0'**
  String get validation_pack_meta_format_number;

  /// No description provided for @validation_pack_meta_format_range.
  ///
  /// In en, this message translates to:
  /// **'Below the min format'**
  String get validation_pack_meta_format_range;

  /// No description provided for @project_selection_edit_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit project'**
  String get project_selection_edit_tooltip;

  /// No description provided for @dialog_sound_create.
  ///
  /// In en, this message translates to:
  /// **'Create new sound event'**
  String get dialog_sound_create;

  /// No description provided for @dialog_expression_create.
  ///
  /// In en, this message translates to:
  /// **'Create new expression'**
  String get dialog_expression_create;

  /// No description provided for @expression_section_formula.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get expression_section_formula;

  /// No description provided for @expression_field_expression.
  ///
  /// In en, this message translates to:
  /// **'Expression'**
  String get expression_field_expression;

  /// No description provided for @expression_rendered_formula_label.
  ///
  /// In en, this message translates to:
  /// **'Rendered formula'**
  String get expression_rendered_formula_label;

  /// No description provided for @expression_hint_expression.
  ///
  /// In en, this message translates to:
  /// **'An EvalEx formula, e.g. a * 2 + sqrt(b). Use + - * / ^ %, comparisons, && || ! for logic (not and/or), functions such as MAX, MIN, ROUND or IF, and the variables declared on the Variables tab.'**
  String get expression_hint_expression;

  /// No description provided for @expression_operator_alias.
  ///
  /// In en, this message translates to:
  /// **'{text}, also written {alias}'**
  String expression_operator_alias(String text, String alias);

  /// No description provided for @expression_operator_group_arithmetic.
  ///
  /// In en, this message translates to:
  /// **'Arithmetic'**
  String get expression_operator_group_arithmetic;

  /// No description provided for @expression_operator_group_comparison.
  ///
  /// In en, this message translates to:
  /// **'Comparison'**
  String get expression_operator_group_comparison;

  /// No description provided for @expression_operator_group_logic.
  ///
  /// In en, this message translates to:
  /// **'Logic'**
  String get expression_operator_group_logic;

  /// No description provided for @expression_operator_group_other.
  ///
  /// In en, this message translates to:
  /// **'Other operators'**
  String get expression_operator_group_other;

  /// No description provided for @expression_toolbar_punctuation.
  ///
  /// In en, this message translates to:
  /// **'Parentheses and comma'**
  String get expression_toolbar_punctuation;

  /// No description provided for @expression_hint_expression_short.
  ///
  /// In en, this message translates to:
  /// **'An EvalEx formula, e.g. a * 2 + sqrt(b).'**
  String get expression_hint_expression_short;

  /// No description provided for @expression_hint_expression_more.
  ///
  /// In en, this message translates to:
  /// **'More about formulas'**
  String get expression_hint_expression_more;

  /// No description provided for @expression_formula_variables_label.
  ///
  /// In en, this message translates to:
  /// **'Insert a variable'**
  String get expression_formula_variables_label;

  /// No description provided for @expression_formula_variables_empty.
  ///
  /// In en, this message translates to:
  /// **'No variables yet. Declare them on the Variables tab to insert and suggest them here.'**
  String get expression_formula_variables_empty;

  /// No description provided for @expression_toolbar_parenthesis.
  ///
  /// In en, this message translates to:
  /// **'Parenthesis, wraps the selection'**
  String get expression_toolbar_parenthesis;

  /// No description provided for @expression_toolbar_comma.
  ///
  /// In en, this message translates to:
  /// **'Separates the arguments of a function'**
  String get expression_toolbar_comma;

  /// No description provided for @expression_operator_tooltip.
  ///
  /// In en, this message translates to:
  /// **'{kind}, precedence {precedence}'**
  String expression_operator_tooltip(String kind, int precedence);

  /// No description provided for @expression_operator_kind_infix.
  ///
  /// In en, this message translates to:
  /// **'Infix'**
  String get expression_operator_kind_infix;

  /// No description provided for @expression_operator_kind_prefix.
  ///
  /// In en, this message translates to:
  /// **'Prefix'**
  String get expression_operator_kind_prefix;

  /// No description provided for @expression_operator_kind_postfix.
  ///
  /// In en, this message translates to:
  /// **'Postfix'**
  String get expression_operator_kind_postfix;

  /// No description provided for @expression_operator_kind_other.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get expression_operator_kind_other;

  /// No description provided for @expression_functions_title.
  ///
  /// In en, this message translates to:
  /// **'Functions and constants'**
  String get expression_functions_title;

  /// No description provided for @expression_insert_function.
  ///
  /// In en, this message translates to:
  /// **'Insert function'**
  String get expression_insert_function;

  /// No description provided for @expression_functions_search_label.
  ///
  /// In en, this message translates to:
  /// **'Search functions and constants'**
  String get expression_functions_search_label;

  /// No description provided for @expression_functions_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Functions and constants load from the backend. They are unavailable right now, the formula can still be typed.'**
  String get expression_functions_unavailable;

  /// No description provided for @expression_functions_empty_search.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches the search.'**
  String get expression_functions_empty_search;

  /// No description provided for @expression_functions_group_basic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get expression_functions_group_basic;

  /// No description provided for @expression_functions_group_string.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get expression_functions_group_string;

  /// No description provided for @expression_functions_group_date_time.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get expression_functions_group_date_time;

  /// No description provided for @expression_functions_group_trigonometric.
  ///
  /// In en, this message translates to:
  /// **'Trigonometric'**
  String get expression_functions_group_trigonometric;

  /// No description provided for @expression_functions_group_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expression_functions_group_other;

  /// No description provided for @expression_functions_group_constants.
  ///
  /// In en, this message translates to:
  /// **'Constants'**
  String get expression_functions_group_constants;

  /// No description provided for @expression_functions_all_groups.
  ///
  /// In en, this message translates to:
  /// **'All groups'**
  String get expression_functions_all_groups;

  /// No description provided for @expression_functions_filter_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter by group'**
  String get expression_functions_filter_tooltip;

  /// No description provided for @expression_functions_search_in.
  ///
  /// In en, this message translates to:
  /// **'Search in {group}'**
  String expression_functions_search_in(String group);

  /// No description provided for @expression_functions_group_only.
  ///
  /// In en, this message translates to:
  /// **'Only show {group}'**
  String expression_functions_group_only(String group);

  /// No description provided for @expression_suggestion_constant.
  ///
  /// In en, this message translates to:
  /// **'Constant {value}'**
  String expression_suggestion_constant(String value);

  /// No description provided for @expression_suggestion_function.
  ///
  /// In en, this message translates to:
  /// **'Function'**
  String get expression_suggestion_function;

  /// No description provided for @expression_variables_empty_header.
  ///
  /// In en, this message translates to:
  /// **'No variables yet'**
  String get expression_variables_empty_header;

  /// No description provided for @expression_variables_empty_subheader.
  ///
  /// In en, this message translates to:
  /// **'Add a variable for each name the expression reads.'**
  String get expression_variables_empty_subheader;

  /// No description provided for @expression_variable_add_title.
  ///
  /// In en, this message translates to:
  /// **'Add variable'**
  String get expression_variable_add_title;

  /// No description provided for @expression_variable_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit variable'**
  String get expression_variable_edit_title;

  /// No description provided for @expression_variable_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete variable'**
  String get expression_variable_delete_title;

  /// No description provided for @expression_variable_name_label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expression_variable_name_label;

  /// No description provided for @expression_variable_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. radius'**
  String get expression_variable_name_hint;

  /// No description provided for @expression_variable_name_invalid.
  ///
  /// In en, this message translates to:
  /// **'Start with a letter or underscore, then use only letters, digits and underscores'**
  String get expression_variable_name_invalid;

  /// No description provided for @expression_variable_name_duplicate.
  ///
  /// In en, this message translates to:
  /// **'A variable named {name} already exists'**
  String expression_variable_name_duplicate(String name);

  /// No description provided for @expression_variable_type_label.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expression_variable_type_label;

  /// No description provided for @expression_variable_type_number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get expression_variable_type_number;

  /// No description provided for @expression_variable_type_boolean.
  ///
  /// In en, this message translates to:
  /// **'Boolean'**
  String get expression_variable_type_boolean;

  /// No description provided for @expression_variable_type_string.
  ///
  /// In en, this message translates to:
  /// **'String'**
  String get expression_variable_type_string;

  /// No description provided for @expression_variable_test_value_label.
  ///
  /// In en, this message translates to:
  /// **'Test value'**
  String get expression_variable_test_value_label;

  /// No description provided for @expression_variable_test_value_hint.
  ///
  /// In en, this message translates to:
  /// **'Optional, the value it is tried with'**
  String get expression_variable_test_value_hint;

  /// No description provided for @expression_variable_test_value_none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get expression_variable_test_value_none;

  /// No description provided for @expression_variable_no_test_value.
  ///
  /// In en, this message translates to:
  /// **'No test value'**
  String get expression_variable_no_test_value;

  /// No description provided for @expression_preview_section_variables.
  ///
  /// In en, this message translates to:
  /// **'Variables'**
  String get expression_preview_section_variables;

  /// No description provided for @expression_preview_no_variables.
  ///
  /// In en, this message translates to:
  /// **'This expression reads no variables.'**
  String get expression_preview_no_variables;

  /// No description provided for @expression_preview_empty_hint.
  ///
  /// In en, this message translates to:
  /// **'Write an expression on the General tab to evaluate it.'**
  String get expression_preview_empty_hint;

  /// No description provided for @expression_preview_result_label.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get expression_preview_result_label;

  /// No description provided for @expression_preview_error.
  ///
  /// In en, this message translates to:
  /// **'The expression could not be evaluated. Try again.'**
  String get expression_preview_error;

  /// No description provided for @expression_validation_valid.
  ///
  /// In en, this message translates to:
  /// **'Valid formula'**
  String get expression_validation_valid;

  /// No description provided for @expression_validation_undefined.
  ///
  /// In en, this message translates to:
  /// **'Not declared: {names}'**
  String expression_validation_undefined(String names);

  /// No description provided for @expression_validation_declare.
  ///
  /// In en, this message translates to:
  /// **'Declare'**
  String get expression_validation_declare;

  /// No description provided for @expression_validation_declare_all.
  ///
  /// In en, this message translates to:
  /// **'Declare all'**
  String get expression_validation_declare_all;

  /// No description provided for @dialog_expression_function_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete function'**
  String get dialog_expression_function_delete_title;

  /// No description provided for @dialog_expression_function_create.
  ///
  /// In en, this message translates to:
  /// **'Create new function'**
  String get dialog_expression_function_create;

  /// No description provided for @dialog_expression_function_identifier_label.
  ///
  /// In en, this message translates to:
  /// **'Called in formulas as'**
  String get dialog_expression_function_identifier_label;

  /// No description provided for @dialog_expression_function_identifier_note.
  ///
  /// In en, this message translates to:
  /// **'Can be changed later on the General tab'**
  String get dialog_expression_function_identifier_note;

  /// No description provided for @tab_parameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get tab_parameters;

  /// No description provided for @tab_interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get tab_interface;

  /// No description provided for @expression_function_command_create.
  ///
  /// In en, this message translates to:
  /// **'New function'**
  String get expression_function_command_create;

  /// No description provided for @expression_function_palette_kind.
  ///
  /// In en, this message translates to:
  /// **'Functions'**
  String get expression_function_palette_kind;

  /// No description provided for @expression_function_group_project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get expression_function_group_project;

  /// No description provided for @expression_function_section_signature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get expression_function_section_signature;

  /// No description provided for @expression_function_section_body.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get expression_function_section_body;

  /// No description provided for @expression_function_section_stub.
  ///
  /// In en, this message translates to:
  /// **'Test stub (optional)'**
  String get expression_function_section_stub;

  /// No description provided for @expression_function_stub_hint.
  ///
  /// In en, this message translates to:
  /// **'An interface is implemented by the game runtime. The stub is only evaluated in the preview in Stelaris and is not part of the generated interface.'**
  String get expression_function_stub_hint;

  /// No description provided for @expression_function_field_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get expression_function_field_name;

  /// No description provided for @expression_function_field_name_hint.
  ///
  /// In en, this message translates to:
  /// **'The name formulas call the function by in game'**
  String get expression_function_field_name_hint;

  /// No description provided for @expression_function_name_invalid.
  ///
  /// In en, this message translates to:
  /// **'Start with a letter or underscore, then use only letters, digits and underscores'**
  String get expression_function_name_invalid;

  /// No description provided for @expression_function_field_kind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get expression_function_field_kind;

  /// No description provided for @expression_function_kind_formula.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get expression_function_kind_formula;

  /// No description provided for @expression_function_kind_interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get expression_function_kind_interface;

  /// No description provided for @expression_function_kind_formula_hint.
  ///
  /// In en, this message translates to:
  /// **'The body is an EvalEx formula over the parameters. It may call built-in functions and other functions of the project.'**
  String get expression_function_kind_formula_hint;

  /// No description provided for @expression_function_kind_interface_hint.
  ///
  /// In en, this message translates to:
  /// **'The game runtime implements this function. Only its signature is used, and a Java interface is generated from it.'**
  String get expression_function_kind_interface_hint;

  /// No description provided for @expression_function_field_return_type.
  ///
  /// In en, this message translates to:
  /// **'Return type'**
  String get expression_function_field_return_type;

  /// No description provided for @expression_function_return_number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get expression_function_return_number;

  /// No description provided for @expression_function_return_boolean.
  ///
  /// In en, this message translates to:
  /// **'Boolean'**
  String get expression_function_return_boolean;

  /// No description provided for @expression_function_return_string.
  ///
  /// In en, this message translates to:
  /// **'String'**
  String get expression_function_return_string;

  /// No description provided for @expression_function_parameter_add_title.
  ///
  /// In en, this message translates to:
  /// **'Add parameter'**
  String get expression_function_parameter_add_title;

  /// No description provided for @expression_function_parameter_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit parameter'**
  String get expression_function_parameter_edit_title;

  /// No description provided for @expression_function_parameter_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete parameter'**
  String get expression_function_parameter_delete_title;

  /// No description provided for @expression_function_parameters_empty_header.
  ///
  /// In en, this message translates to:
  /// **'No parameters yet'**
  String get expression_function_parameters_empty_header;

  /// No description provided for @expression_function_parameters_empty_subheader.
  ///
  /// In en, this message translates to:
  /// **'Add a parameter for each value the function takes.'**
  String get expression_function_parameters_empty_subheader;

  /// No description provided for @expression_function_preview_parameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get expression_function_preview_parameters;

  /// No description provided for @expression_function_preview_no_parameters.
  ///
  /// In en, this message translates to:
  /// **'This function takes no parameters.'**
  String get expression_function_preview_no_parameters;

  /// No description provided for @expression_function_preview_empty_hint.
  ///
  /// In en, this message translates to:
  /// **'Write a body to see its result.'**
  String get expression_function_preview_empty_hint;

  /// No description provided for @expression_function_preview_interface_hint.
  ///
  /// In en, this message translates to:
  /// **'The game runtime implements this function. Write a test stub to try it here.'**
  String get expression_function_preview_interface_hint;

  /// No description provided for @expression_function_interface_formula_header.
  ///
  /// In en, this message translates to:
  /// **'Formulas have no interface'**
  String get expression_function_interface_formula_header;

  /// No description provided for @expression_function_interface_formula_subheader.
  ///
  /// In en, this message translates to:
  /// **'Only an interface function appears in the generated Java source. A formula is evaluated by the backend.'**
  String get expression_function_interface_formula_subheader;

  /// No description provided for @expression_function_interface_no_project.
  ///
  /// In en, this message translates to:
  /// **'Select a project to see its generated interface.'**
  String get expression_function_interface_no_project;

  /// No description provided for @expression_function_interface_title.
  ///
  /// In en, this message translates to:
  /// **'Generated Java interface'**
  String get expression_function_interface_title;

  /// No description provided for @expression_function_interface_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy source'**
  String get expression_function_interface_copy;

  /// No description provided for @expression_function_interface_error.
  ///
  /// In en, this message translates to:
  /// **'The interface could not be loaded.'**
  String get expression_function_interface_error;

  /// No description provided for @expression_function_interface_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get expression_function_interface_retry;

  /// No description provided for @expression_variable_unused.
  ///
  /// In en, this message translates to:
  /// **'Not used in the formula'**
  String get expression_variable_unused;

  /// No description provided for @dialog_model_key_label.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get dialog_model_key_label;

  /// No description provided for @dialog_model_key_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. my_entry'**
  String get dialog_model_key_hint;

  /// No description provided for @dialog_model_name_label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get dialog_model_name_label;

  /// No description provided for @dialog_model_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. My Entry'**
  String get dialog_model_name_hint;

  /// No description provided for @dialog_model_preview_label.
  ///
  /// In en, this message translates to:
  /// **'NamespacedKey Preview'**
  String get dialog_model_preview_label;

  /// No description provided for @dialog_model_create_button.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get dialog_model_create_button;

  /// No description provided for @tooltip_more_actions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get tooltip_more_actions;

  /// No description provided for @menu_item_info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get menu_item_info;

  /// No description provided for @menu_item_edit_notes.
  ///
  /// In en, this message translates to:
  /// **'Edit notes'**
  String get menu_item_edit_notes;

  /// No description provided for @menu_item_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get menu_item_copy;

  /// No description provided for @dialog_item_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy item'**
  String get dialog_item_copy;

  /// No description provided for @dialog_font_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy font'**
  String get dialog_font_copy;

  /// No description provided for @dialog_sound_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy sound event'**
  String get dialog_sound_copy;

  /// No description provided for @dialog_advancement_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy advancement'**
  String get dialog_advancement_copy;

  /// No description provided for @dialog_attribute_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy attribute'**
  String get dialog_attribute_copy;

  /// No description provided for @dialog_model_copy_button.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get dialog_model_copy_button;

  /// No description provided for @dialog_model_copy_project_label.
  ///
  /// In en, this message translates to:
  /// **'Target project'**
  String get dialog_model_copy_project_label;

  /// No description provided for @dialog_model_copy_relations_label.
  ///
  /// In en, this message translates to:
  /// **'Copy along'**
  String get dialog_model_copy_relations_label;

  /// No description provided for @copy_relation_lore.
  ///
  /// In en, this message translates to:
  /// **'Lore'**
  String get copy_relation_lore;

  /// No description provided for @copy_relation_flags.
  ///
  /// In en, this message translates to:
  /// **'Flags'**
  String get copy_relation_flags;

  /// No description provided for @copy_relation_enchantments.
  ///
  /// In en, this message translates to:
  /// **'Enchantments'**
  String get copy_relation_enchantments;

  /// No description provided for @copy_relation_sources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get copy_relation_sources;

  /// No description provided for @copy_relation_chars.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get copy_relation_chars;

  /// No description provided for @dialog_model_copy_name_suffix.
  ///
  /// In en, this message translates to:
  /// **' (Copy)'**
  String get dialog_model_copy_name_suffix;

  /// No description provided for @dialog_model_copy_key_suffix.
  ///
  /// In en, this message translates to:
  /// **'-copy'**
  String get dialog_model_copy_key_suffix;

  /// No description provided for @copy_success.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copy_success;

  /// No description provided for @copy_success_other_project.
  ///
  /// In en, this message translates to:
  /// **'Copied to {project}'**
  String copy_success_other_project(String project);

  /// No description provided for @copy_switch_project.
  ///
  /// In en, this message translates to:
  /// **'Switch project'**
  String get copy_switch_project;

  /// {menu} is replaced by the icon of the card's menu button.
  ///
  /// In en, this message translates to:
  /// **'To edit the notes, open {menu} on the overview card and choose Edit notes.'**
  String notes_edit_in_overview(String menu);

  /// No description provided for @tooltip_notes_present.
  ///
  /// In en, this message translates to:
  /// **'Has notes'**
  String get tooltip_notes_present;

  /// No description provided for @dialog_notes_title.
  ///
  /// In en, this message translates to:
  /// **'Notes for {name}'**
  String dialog_notes_title(String name);

  /// No description provided for @dialog_model_info_id_label.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get dialog_model_info_id_label;

  /// No description provided for @dialog_model_info_created_label.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get dialog_model_info_created_label;

  /// No description provided for @dialog_model_info_modified_label.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get dialog_model_info_modified_label;

  /// No description provided for @button_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get button_close;

  /// No description provided for @tooltip_copy_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get tooltip_copy_to_clipboard;

  /// No description provided for @snackbar_copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get snackbar_copied_to_clipboard;

  /// No description provided for @snackbar_project_not_found.
  ///
  /// In en, this message translates to:
  /// **'This link points to a project that no longer exists or that you can\'t access.'**
  String get snackbar_project_not_found;

  /// No description provided for @snackbar_model_not_found.
  ///
  /// In en, this message translates to:
  /// **'This link points to something that no longer exists or that you can\'t access.'**
  String get snackbar_model_not_found;

  /// No description provided for @snackbar_link_copied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get snackbar_link_copied;

  /// No description provided for @action_copy_link.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get action_copy_link;

  /// No description provided for @gate_opening_project.
  ///
  /// In en, this message translates to:
  /// **'Opening project…'**
  String get gate_opening_project;

  /// No description provided for @gate_opening_attribute.
  ///
  /// In en, this message translates to:
  /// **'Opening attribute…'**
  String get gate_opening_attribute;

  /// No description provided for @gate_opening_item.
  ///
  /// In en, this message translates to:
  /// **'Opening item…'**
  String get gate_opening_item;

  /// No description provided for @gate_opening_advancement.
  ///
  /// In en, this message translates to:
  /// **'Opening advancement…'**
  String get gate_opening_advancement;

  /// No description provided for @gate_opening_font.
  ///
  /// In en, this message translates to:
  /// **'Opening font…'**
  String get gate_opening_font;

  /// No description provided for @gate_opening_sound.
  ///
  /// In en, this message translates to:
  /// **'Opening sound…'**
  String get gate_opening_sound;

  /// No description provided for @gate_opening_blockstate.
  ///
  /// In en, this message translates to:
  /// **'Opening blockstate…'**
  String get gate_opening_blockstate;

  /// No description provided for @gate_opening_expression.
  ///
  /// In en, this message translates to:
  /// **'Opening expression…'**
  String get gate_opening_expression;

  /// No description provided for @gate_opening_function.
  ///
  /// In en, this message translates to:
  /// **'Opening function…'**
  String get gate_opening_function;

  /// No description provided for @command_bar_search_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Focus search'**
  String get command_bar_search_tooltip;

  /// No description provided for @command_bar_filter_sort_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get command_bar_filter_sort_tooltip;

  /// No description provided for @command_bar_refresh_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get command_bar_refresh_tooltip;

  /// No description provided for @command_palette_no_results.
  ///
  /// In en, this message translates to:
  /// **'No matching commands'**
  String get command_palette_no_results;

  /// No description provided for @command_palette_group_navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get command_palette_group_navigation;

  /// No description provided for @command_palette_group_interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get command_palette_group_interface;

  /// No description provided for @command_palette_group_backend.
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get command_palette_group_backend;

  /// No description provided for @command_go_to.
  ///
  /// In en, this message translates to:
  /// **'Go to {page}'**
  String command_go_to(String page);

  /// No description provided for @command_go_to_keywords.
  ///
  /// In en, this message translates to:
  /// **'navigate open page'**
  String get command_go_to_keywords;

  /// No description provided for @command_go_to_projects.
  ///
  /// In en, this message translates to:
  /// **'Go to project list'**
  String get command_go_to_projects;

  /// No description provided for @command_go_to_projects_keywords.
  ///
  /// In en, this message translates to:
  /// **'switch change select project'**
  String get command_go_to_projects_keywords;

  /// No description provided for @command_toggle_dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Toggle dark mode'**
  String get command_toggle_dark_mode;

  /// No description provided for @command_toggle_dark_mode_keywords.
  ///
  /// In en, this message translates to:
  /// **'theme light night appearance'**
  String get command_toggle_dark_mode_keywords;

  /// No description provided for @command_toggle_system_theme.
  ///
  /// In en, this message translates to:
  /// **'Toggle system theme'**
  String get command_toggle_system_theme;

  /// No description provided for @command_toggle_system_theme_keywords.
  ///
  /// In en, this message translates to:
  /// **'follow system appearance automatic'**
  String get command_toggle_system_theme_keywords;

  /// No description provided for @command_open_settings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get command_open_settings;

  /// No description provided for @command_open_settings_keywords.
  ///
  /// In en, this message translates to:
  /// **'preferences options configuration'**
  String get command_open_settings_keywords;

  /// No description provided for @command_open_build.
  ///
  /// In en, this message translates to:
  /// **'Open build dialog'**
  String get command_open_build;

  /// No description provided for @command_open_build_keywords.
  ///
  /// In en, this message translates to:
  /// **'generate release download code'**
  String get command_open_build_keywords;

  /// No description provided for @command_reload_list.
  ///
  /// In en, this message translates to:
  /// **'Reload current list'**
  String get command_reload_list;

  /// No description provided for @command_reload_list_keywords.
  ///
  /// In en, this message translates to:
  /// **'refresh fetch update'**
  String get command_reload_list_keywords;

  /// No description provided for @command_reload_list_success.
  ///
  /// In en, this message translates to:
  /// **'List reloaded'**
  String get command_reload_list_success;

  /// No description provided for @command_reload_list_failure.
  ///
  /// In en, this message translates to:
  /// **'Could not reload the list'**
  String get command_reload_list_failure;

  /// No description provided for @command_reload_branches.
  ///
  /// In en, this message translates to:
  /// **'Reload git branches'**
  String get command_reload_branches;

  /// No description provided for @command_reload_branches_keywords.
  ///
  /// In en, this message translates to:
  /// **'refresh fetch git branch'**
  String get command_reload_branches_keywords;

  /// No description provided for @command_reload_branches_success.
  ///
  /// In en, this message translates to:
  /// **'Branches reloaded'**
  String get command_reload_branches_success;

  /// No description provided for @command_reload_branches_failure.
  ///
  /// In en, this message translates to:
  /// **'Could not reload the branches'**
  String get command_reload_branches_failure;

  /// No description provided for @command_palette_group_entities.
  ///
  /// In en, this message translates to:
  /// **'Entities'**
  String get command_palette_group_entities;

  /// No description provided for @command_palette_group_projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get command_palette_group_projects;

  /// No description provided for @command_palette_group_help.
  ///
  /// In en, this message translates to:
  /// **'Syntax'**
  String get command_palette_group_help;

  /// No description provided for @command_palette_mode_commands.
  ///
  /// In en, this message translates to:
  /// **'Commands'**
  String get command_palette_mode_commands;

  /// No description provided for @command_palette_mode_commands_help.
  ///
  /// In en, this message translates to:
  /// **'Run a command'**
  String get command_palette_mode_commands_help;

  /// No description provided for @command_palette_mode_entities.
  ///
  /// In en, this message translates to:
  /// **'Entities'**
  String get command_palette_mode_entities;

  /// No description provided for @command_palette_mode_entities_help.
  ///
  /// In en, this message translates to:
  /// **'Open an item, font, sound, advancement, attribute or expression'**
  String get command_palette_mode_entities_help;

  /// No description provided for @command_palette_mode_projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get command_palette_mode_projects;

  /// No description provided for @command_palette_mode_projects_help.
  ///
  /// In en, this message translates to:
  /// **'Switch to another project'**
  String get command_palette_mode_projects_help;

  /// No description provided for @command_palette_mode_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get command_palette_mode_settings;

  /// No description provided for @command_palette_mode_settings_help.
  ///
  /// In en, this message translates to:
  /// **'Change the theme or open the settings'**
  String get command_palette_mode_settings_help;

  /// No description provided for @command_palette_mode_help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get command_palette_mode_help;

  /// No description provided for @command_palette_kind_items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get command_palette_kind_items;

  /// No description provided for @command_palette_kind_fonts.
  ///
  /// In en, this message translates to:
  /// **'Fonts'**
  String get command_palette_kind_fonts;

  /// No description provided for @command_palette_kind_sounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get command_palette_kind_sounds;

  /// No description provided for @command_palette_kind_expressions.
  ///
  /// In en, this message translates to:
  /// **'Expressions'**
  String get command_palette_kind_expressions;

  /// No description provided for @command_palette_kind_advancements.
  ///
  /// In en, this message translates to:
  /// **'Advancements'**
  String get command_palette_kind_advancements;

  /// No description provided for @command_palette_kind_attributes.
  ///
  /// In en, this message translates to:
  /// **'Attributes'**
  String get command_palette_kind_attributes;

  /// No description provided for @command_palette_aliases.
  ///
  /// In en, this message translates to:
  /// **'Also: {aliases}'**
  String command_palette_aliases(String aliases);

  /// No description provided for @command_palette_loaded_only.
  ///
  /// In en, this message translates to:
  /// **'Only entries that are already loaded are searched'**
  String get command_palette_loaded_only;

  /// No description provided for @command_palette_searching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get command_palette_searching;

  /// No description provided for @command_palette_search_failed.
  ///
  /// In en, this message translates to:
  /// **'The search service is unavailable; showing loaded entries'**
  String get command_palette_search_failed;

  /// No description provided for @command_palette_capped.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {matched} shown'**
  String command_palette_capped(int shown, int matched);

  /// No description provided for @command_palette_fallback_entities.
  ///
  /// In en, this message translates to:
  /// **'Search entities for “{text}”'**
  String command_palette_fallback_entities(String text);

  /// No description provided for @command_palette_fallback_projects.
  ///
  /// In en, this message translates to:
  /// **'Search projects for “{text}”'**
  String command_palette_fallback_projects(String text);

  /// No description provided for @command_palette_remove_mode.
  ///
  /// In en, this message translates to:
  /// **'Leave this mode'**
  String get command_palette_remove_mode;

  /// No description provided for @command_palette_hint_commands.
  ///
  /// In en, this message translates to:
  /// **'Search commands'**
  String get command_palette_hint_commands;

  /// No description provided for @command_palette_hint_entities.
  ///
  /// In en, this message translates to:
  /// **'Search loaded items, fonts, sounds, advancements, attributes and expressions'**
  String get command_palette_hint_entities;

  /// No description provided for @command_palette_hint_kind.
  ///
  /// In en, this message translates to:
  /// **'Search loaded {kind}'**
  String command_palette_hint_kind(String kind);

  /// No description provided for @command_palette_hint_projects.
  ///
  /// In en, this message translates to:
  /// **'Search a project to switch to'**
  String get command_palette_hint_projects;

  /// No description provided for @command_palette_hint_settings.
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get command_palette_hint_settings;

  /// No description provided for @command_palette_hint_help.
  ///
  /// In en, this message translates to:
  /// **'Pick a mode, or type its prefix'**
  String get command_palette_hint_help;

  /// No description provided for @command_palette_mode_navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get command_palette_mode_navigation;

  /// No description provided for @command_palette_mode_navigation_help.
  ///
  /// In en, this message translates to:
  /// **'Go to a page'**
  String get command_palette_mode_navigation_help;

  /// No description provided for @command_palette_hint_navigation.
  ///
  /// In en, this message translates to:
  /// **'Search pages to go to'**
  String get command_palette_hint_navigation;

  /// No description provided for @command_palette_help_keyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get command_palette_help_keyboard;

  /// No description provided for @command_palette_key_move.
  ///
  /// In en, this message translates to:
  /// **'Move the highlight'**
  String get command_palette_key_move;

  /// No description provided for @command_palette_key_run.
  ///
  /// In en, this message translates to:
  /// **'Run the highlighted entry'**
  String get command_palette_key_run;

  /// No description provided for @command_palette_key_close.
  ///
  /// In en, this message translates to:
  /// **'Close the palette'**
  String get command_palette_key_close;

  /// No description provided for @command_palette_key_leave.
  ///
  /// In en, this message translates to:
  /// **'Leave the mode when the field is empty'**
  String get command_palette_key_leave;

  /// No description provided for @command_palette_key_toggle.
  ///
  /// In en, this message translates to:
  /// **'Open or close the palette'**
  String get command_palette_key_toggle;

  /// No description provided for @command_palette_footer_move.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get command_palette_footer_move;

  /// No description provided for @command_palette_footer_run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get command_palette_footer_run;

  /// No description provided for @command_palette_footer_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get command_palette_footer_close;

  /// No description provided for @command_palette_footer_help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get command_palette_footer_help;

  /// No description provided for @command_palette_footer_step_in.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get command_palette_footer_step_in;

  /// No description provided for @command_palette_footer_step_out.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get command_palette_footer_step_out;

  /// No description provided for @command_palette_current_page.
  ///
  /// In en, this message translates to:
  /// **'Current page'**
  String get command_palette_current_page;

  /// No description provided for @command_palette_group_create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get command_palette_group_create;

  /// No description provided for @command_palette_hint_section.
  ///
  /// In en, this message translates to:
  /// **'Search {section}, or ? for more'**
  String command_palette_hint_section(String section);

  /// No description provided for @command_palette_filter_list.
  ///
  /// In en, this message translates to:
  /// **'Filter {section} by “{text}”'**
  String command_palette_filter_list(String section, String text);

  /// No description provided for @command_palette_show_matching.
  ///
  /// In en, this message translates to:
  /// **'Show {section} matching “{text}”'**
  String command_palette_show_matching(String section, String text);

  /// No description provided for @command_create_item.
  ///
  /// In en, this message translates to:
  /// **'New item'**
  String get command_create_item;

  /// No description provided for @command_create_font.
  ///
  /// In en, this message translates to:
  /// **'New font'**
  String get command_create_font;

  /// No description provided for @command_create_sound.
  ///
  /// In en, this message translates to:
  /// **'New sound'**
  String get command_create_sound;

  /// No description provided for @command_create_expression.
  ///
  /// In en, this message translates to:
  /// **'New expression'**
  String get command_create_expression;

  /// No description provided for @command_create_advancement.
  ///
  /// In en, this message translates to:
  /// **'New advancement'**
  String get command_create_advancement;

  /// No description provided for @command_create_attribute.
  ///
  /// In en, this message translates to:
  /// **'New attribute'**
  String get command_create_attribute;

  /// No description provided for @command_create_blockstate.
  ///
  /// In en, this message translates to:
  /// **'New blockstate'**
  String get command_create_blockstate;

  /// No description provided for @command_create_keywords.
  ///
  /// In en, this message translates to:
  /// **'create add new'**
  String get command_create_keywords;

  /// No description provided for @command_delete_entry.
  ///
  /// In en, this message translates to:
  /// **'Delete…'**
  String get command_delete_entry;

  /// No description provided for @command_delete_keywords.
  ///
  /// In en, this message translates to:
  /// **'delete remove'**
  String get command_delete_keywords;

  /// No description provided for @command_copy_link.
  ///
  /// In en, this message translates to:
  /// **'Copy link to this page'**
  String get command_copy_link;

  /// No description provided for @command_copy_link_keywords.
  ///
  /// In en, this message translates to:
  /// **'share url address clipboard'**
  String get command_copy_link_keywords;

  /// No description provided for @command_delete_this_item.
  ///
  /// In en, this message translates to:
  /// **'Delete this item…'**
  String get command_delete_this_item;

  /// No description provided for @command_delete_this_font.
  ///
  /// In en, this message translates to:
  /// **'Delete this font…'**
  String get command_delete_this_font;

  /// No description provided for @command_delete_this_sound.
  ///
  /// In en, this message translates to:
  /// **'Delete this sound…'**
  String get command_delete_this_sound;

  /// No description provided for @command_delete_this_expression.
  ///
  /// In en, this message translates to:
  /// **'Delete this expression…'**
  String get command_delete_this_expression;

  /// No description provided for @command_delete_this_advancement.
  ///
  /// In en, this message translates to:
  /// **'Delete this advancement…'**
  String get command_delete_this_advancement;

  /// No description provided for @command_palette_key_step_in.
  ///
  /// In en, this message translates to:
  /// **'Show the tabs of the highlighted entry'**
  String get command_palette_key_step_in;

  /// No description provided for @command_palette_key_step_out.
  ///
  /// In en, this message translates to:
  /// **'Back to the list, with the cursor at the start'**
  String get command_palette_key_step_out;

  /// No description provided for @command_palette_hint_drill.
  ///
  /// In en, this message translates to:
  /// **'{name}: pick a tab or an action'**
  String command_palette_hint_drill(String name);

  /// No description provided for @sort_name_ascending.
  ///
  /// In en, this message translates to:
  /// **'Name (A–Z)'**
  String get sort_name_ascending;

  /// No description provided for @sort_name_descending.
  ///
  /// In en, this message translates to:
  /// **'Name (Z–A)'**
  String get sort_name_descending;

  /// No description provided for @sort_created_newest_first.
  ///
  /// In en, this message translates to:
  /// **'Created (newest first)'**
  String get sort_created_newest_first;

  /// No description provided for @sort_created_oldest_first.
  ///
  /// In en, this message translates to:
  /// **'Created (oldest first)'**
  String get sort_created_oldest_first;

  /// No description provided for @filter_attribute_has_default_value.
  ///
  /// In en, this message translates to:
  /// **'Has default value'**
  String get filter_attribute_has_default_value;

  /// No description provided for @filter_attribute_has_maximum_value.
  ///
  /// In en, this message translates to:
  /// **'Has maximum value'**
  String get filter_attribute_has_maximum_value;

  /// No description provided for @filter_attribute_synced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get filter_attribute_synced;

  /// No description provided for @model_card_created_prefix.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get model_card_created_prefix;

  /// No description provided for @model_card_edited_prefix.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get model_card_edited_prefix;

  /// No description provided for @relative_time_just_now.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get relative_time_just_now;

  /// No description provided for @relative_time_minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String relative_time_minutes_ago(int count);

  /// No description provided for @relative_time_hours_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String relative_time_hours_ago(int count);

  /// No description provided for @relative_time_days_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String relative_time_days_ago(int count);

  /// No description provided for @button_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get button_delete;

  /// No description provided for @button_discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get button_discard;

  /// No description provided for @unsaved_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsaved_dialog_title;

  /// No description provided for @unsaved_dialog_message.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Do you want to save them before leaving?'**
  String get unsaved_dialog_message;

  /// No description provided for @unsaved_indicator_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsaved_indicator_tooltip;

  /// No description provided for @app_bar_search_close_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get app_bar_search_close_tooltip;

  /// No description provided for @search_clear_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get search_clear_tooltip;

  /// No description provided for @model_page_load_failed.
  ///
  /// In en, this message translates to:
  /// **'The list could not be loaded'**
  String get model_page_load_failed;

  /// No description provided for @model_page_load_failed_hint.
  ///
  /// In en, this message translates to:
  /// **'The server did not answer. Check the connection and try again.'**
  String get model_page_load_failed_hint;

  /// No description provided for @model_page_load_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get model_page_load_retry;

  /// No description provided for @model_page_reload_failed.
  ///
  /// In en, this message translates to:
  /// **'The list could not be loaded: {reason}'**
  String model_page_reload_failed(String reason);

  /// No description provided for @search_no_results.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get search_no_results;

  /// No description provided for @search_no_results_hint.
  ///
  /// In en, this message translates to:
  /// **'Try another search or reset the filters.'**
  String get search_no_results_hint;

  /// No description provided for @search_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset search'**
  String get search_reset;

  /// No description provided for @choice_edit_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search {label}'**
  String choice_edit_search_hint(String label);

  /// No description provided for @error_title.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error_title;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @empty_data_default_header.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get empty_data_default_header;

  /// No description provided for @empty_data_default_subheader.
  ///
  /// In en, this message translates to:
  /// **'Use the add button to add new data!'**
  String get empty_data_default_subheader;

  /// No description provided for @validation_name_required.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get validation_name_required;

  /// No description provided for @validation_display_name_required.
  ///
  /// In en, this message translates to:
  /// **'Display name is required'**
  String get validation_display_name_required;

  /// No description provided for @validation_key_required.
  ///
  /// In en, this message translates to:
  /// **'Key is required'**
  String get validation_key_required;

  /// No description provided for @validation_namespace_required.
  ///
  /// In en, this message translates to:
  /// **'Key / Namespace is required'**
  String get validation_namespace_required;

  /// No description provided for @validation_no_uppercase.
  ///
  /// In en, this message translates to:
  /// **'Uppercase letters are not allowed'**
  String get validation_no_uppercase;

  /// No description provided for @validation_no_spaces.
  ///
  /// In en, this message translates to:
  /// **'Spaces are not allowed'**
  String get validation_no_spaces;

  /// No description provided for @validation_no_double_dots.
  ///
  /// In en, this message translates to:
  /// **'Double dots (..) are not allowed'**
  String get validation_no_double_dots;

  /// No description provided for @validation_namespace_no_colon.
  ///
  /// In en, this message translates to:
  /// **'Colons (:) are not allowed (only the namespace part, e.g. \"my_project\")'**
  String get validation_namespace_no_colon;

  /// No description provided for @validation_namespace_no_slash.
  ///
  /// In en, this message translates to:
  /// **'Slashes (/) are not allowed in a namespace'**
  String get validation_namespace_no_slash;

  /// No description provided for @validation_key_part_no_colon.
  ///
  /// In en, this message translates to:
  /// **'Colons (:) are not allowed in the key part'**
  String get validation_key_part_no_colon;

  /// No description provided for @validation_namespace_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid namespace (only lowercase letters, numbers, [._-] allowed, e.g. \"my_project\")'**
  String get validation_namespace_invalid;

  /// No description provided for @validation_key_part_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid key (only lowercase letters, numbers, [._/-] allowed, e.g. \"magic_wand\")'**
  String get validation_key_part_invalid;

  /// No description provided for @validation_background_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid texture path (e.g. \"minecraft:gui/advancements/backgrounds/stone\")'**
  String get validation_background_invalid;

  /// No description provided for @validation_sound_key_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid key (e.g. \"entity.player.hurt\" or \"custom:ui/click\")'**
  String get validation_sound_key_invalid;

  /// No description provided for @validation_level_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter a level'**
  String get validation_level_required;

  /// No description provided for @validation_number_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get validation_number_invalid;

  /// No description provided for @validation_maximum.
  ///
  /// In en, this message translates to:
  /// **'The maximum is {max}'**
  String validation_maximum(int max);

  /// No description provided for @validation_max_length.
  ///
  /// In en, this message translates to:
  /// **'At most {max} characters'**
  String validation_max_length(int max);

  /// No description provided for @validation_decimal_maximum.
  ///
  /// In en, this message translates to:
  /// **'The maximum is {max}'**
  String validation_decimal_maximum(String max);

  /// No description provided for @validation_decimal_minimum.
  ///
  /// In en, this message translates to:
  /// **'The minimum is {min}'**
  String validation_decimal_minimum(String min);

  /// No description provided for @validation_minimum.
  ///
  /// In en, this message translates to:
  /// **'The minimum is {min}'**
  String validation_minimum(int min);

  /// No description provided for @validation_positive.
  ///
  /// In en, this message translates to:
  /// **'Enter a number greater than 0'**
  String get validation_positive;

  /// No description provided for @validation_field_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a {field}'**
  String validation_field_required(String field);

  /// No description provided for @validation_integer_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid integer'**
  String get validation_integer_invalid;

  /// No description provided for @validation_codepoint_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter a codepoint'**
  String get validation_codepoint_required;

  /// No description provided for @validation_codepoint_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter code points of 4 to 6 hex digits, separated by spaces (e.g. E000 E001)'**
  String get validation_codepoint_invalid;

  /// No description provided for @validation_codepoint_private_use.
  ///
  /// In en, this message translates to:
  /// **'Only code points of the Private Use Area are allowed (E000–F8FF, F0000–FFFFD, 100000–10FFFD)'**
  String get validation_codepoint_private_use;

  /// No description provided for @validation_font_line_too_long.
  ///
  /// In en, this message translates to:
  /// **'A line holds at most {max} characters, code points above FFFF count twice'**
  String validation_font_line_too_long(int max);

  /// No description provided for @project_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Brief description of the project'**
  String get project_description_hint;

  /// No description provided for @project_labor_toggle.
  ///
  /// In en, this message translates to:
  /// **'Mark as laboratory / experimental project'**
  String get project_labor_toggle;

  /// No description provided for @project_badge_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Click to switch project'**
  String get project_badge_tooltip;

  /// No description provided for @project_labor_badge.
  ///
  /// In en, this message translates to:
  /// **'Labor'**
  String get project_labor_badge;

  /// No description provided for @sound_key.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get sound_key;

  /// No description provided for @sound_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get sound_subtitle;

  /// No description provided for @sound_file_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete file'**
  String get sound_file_delete_title;

  /// No description provided for @sound_file_delete_body.
  ///
  /// In en, this message translates to:
  /// **'The uploaded sound stays in the project.'**
  String get sound_file_delete_body;

  /// No description provided for @sound_section_weight_attenuation.
  ///
  /// In en, this message translates to:
  /// **'Weight & Attenuation'**
  String get sound_section_weight_attenuation;

  /// No description provided for @sound_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get sound_weight;

  /// No description provided for @sound_attenuation_distance.
  ///
  /// In en, this message translates to:
  /// **'Attenuation distance'**
  String get sound_attenuation_distance;

  /// No description provided for @sound_section_volume_pitch.
  ///
  /// In en, this message translates to:
  /// **'Volume & Pitch'**
  String get sound_section_volume_pitch;

  /// No description provided for @sound_volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get sound_volume;

  /// No description provided for @sound_pitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch'**
  String get sound_pitch;

  /// No description provided for @sound_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sound_name;

  /// No description provided for @sound_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your sound name'**
  String get sound_name_hint;

  /// No description provided for @sound_preload.
  ///
  /// In en, this message translates to:
  /// **'Preload'**
  String get sound_preload;

  /// No description provided for @sound_create.
  ///
  /// In en, this message translates to:
  /// **'Create sound'**
  String get sound_create;

  /// No description provided for @sound_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit sound'**
  String get sound_edit;

  /// No description provided for @sound_type_file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get sound_type_file;

  /// No description provided for @sound_type_event.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get sound_type_event;

  /// No description provided for @sound_play_unavailable.
  ///
  /// In en, this message translates to:
  /// **'There is no audio for {key} in this project'**
  String sound_play_unavailable(String key);

  /// No description provided for @sound_play_failed.
  ///
  /// In en, this message translates to:
  /// **'The sound could not be played'**
  String get sound_play_failed;

  /// No description provided for @sound_player_previous.
  ///
  /// In en, this message translates to:
  /// **'Previous file'**
  String get sound_player_previous;

  /// No description provided for @sound_player_next.
  ///
  /// In en, this message translates to:
  /// **'Next file'**
  String get sound_player_next;

  /// No description provided for @sound_player_pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get sound_player_pause;

  /// No description provided for @sound_player_random.
  ///
  /// In en, this message translates to:
  /// **'Play like in the game: a file picked by its weight'**
  String get sound_player_random;

  /// No description provided for @sound_player_close.
  ///
  /// In en, this message translates to:
  /// **'Close the player'**
  String get sound_player_close;

  /// No description provided for @sound_player_apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get sound_player_apply;

  /// No description provided for @sound_player_apply_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Save this volume and pitch to the file'**
  String get sound_player_apply_tooltip;

  /// No description provided for @sound_player_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get sound_player_reset;

  /// No description provided for @sound_player_reset_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Back to the volume and pitch of the file'**
  String get sound_player_reset_tooltip;

  /// No description provided for @sound_player_tune.
  ///
  /// In en, this message translates to:
  /// **'Try out volume and pitch'**
  String get sound_player_tune;

  /// No description provided for @sound_asset_choose.
  ///
  /// In en, this message translates to:
  /// **'Choose uploaded sound'**
  String get sound_asset_choose;

  /// No description provided for @sound_file_plays_event.
  ///
  /// In en, this message translates to:
  /// **'Plays another sound event'**
  String get sound_file_plays_event;

  /// No description provided for @sound_asset_none.
  ///
  /// In en, this message translates to:
  /// **'No uploaded sound, e.g. a vanilla one'**
  String get sound_asset_none;

  /// No description provided for @sound_asset_unlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink the uploaded sound'**
  String get sound_asset_unlink;

  /// No description provided for @sound_files_drop.
  ///
  /// In en, this message translates to:
  /// **'Drop .ogg files to add them to this event'**
  String get sound_files_drop;

  /// No description provided for @sound_picker_title.
  ///
  /// In en, this message translates to:
  /// **'Add sounds'**
  String get sound_picker_title;

  /// No description provided for @sound_picker_drop.
  ///
  /// In en, this message translates to:
  /// **'Drop .ogg files to upload them'**
  String get sound_picker_drop;

  /// No description provided for @sound_picker_upload.
  ///
  /// In en, this message translates to:
  /// **'Drop .ogg files anywhere here to add them, or'**
  String get sound_picker_upload;

  /// No description provided for @sound_picker_skipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One file skipped, only .ogg is supported} other{{count} files skipped, only .ogg is supported}}'**
  String sound_picker_skipped(int count);

  /// No description provided for @sound_drop_rejected.
  ///
  /// In en, this message translates to:
  /// **'Only .ogg files'**
  String get sound_drop_rejected;

  /// No description provided for @sound_picker_sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sound_picker_sort;

  /// No description provided for @sound_picker_manual.
  ///
  /// In en, this message translates to:
  /// **'Add manually, e.g. a vanilla sound or another event'**
  String get sound_picker_manual;

  /// No description provided for @sound_picker_manual_label.
  ///
  /// In en, this message translates to:
  /// **'Vanilla sound or event'**
  String get sound_picker_manual_label;

  /// No description provided for @sound_picker_add.
  ///
  /// In en, this message translates to:
  /// **'Add {count}'**
  String sound_picker_add(int count);

  /// No description provided for @sound_picker_in_event.
  ///
  /// In en, this message translates to:
  /// **'In this event'**
  String get sound_picker_in_event;

  /// No description provided for @sound_picker_empty.
  ///
  /// In en, this message translates to:
  /// **'This project has no sounds yet.'**
  String get sound_picker_empty;

  /// No description provided for @sound_picker_link_failed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One sound could not be added} other{{count} sounds could not be added}}'**
  String sound_picker_link_failed(int count);

  /// No description provided for @asset_upload_waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get asset_upload_waiting;

  /// No description provided for @asset_upload_uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get asset_upload_uploading;

  /// No description provided for @asset_upload_key_taken.
  ///
  /// In en, this message translates to:
  /// **'Every key from {key} on is taken'**
  String asset_upload_key_taken(String key);

  /// No description provided for @asset_upload_failed.
  ///
  /// In en, this message translates to:
  /// **'The upload failed'**
  String get asset_upload_failed;

  /// No description provided for @asset_upload_dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get asset_upload_dismiss;

  /// No description provided for @sound_file_card_subtitle.
  ///
  /// In en, this message translates to:
  /// **'{type} · Volume {volume} · Pitch {pitch} · Weight {weight}'**
  String sound_file_card_subtitle(
    String type,
    String volume,
    String pitch,
    int weight,
  );

  /// No description provided for @font_char_label.
  ///
  /// In en, this message translates to:
  /// **'Code points *'**
  String get font_char_label;

  /// No description provided for @font_char_helper.
  ///
  /// In en, this message translates to:
  /// **'Hex code points separated by spaces, e.g. E000 E001'**
  String get font_char_helper;

  /// No description provided for @font_char_info_title.
  ///
  /// In en, this message translates to:
  /// **'Font characters'**
  String get font_char_info_title;

  /// No description provided for @font_char_info_intro.
  ///
  /// In en, this message translates to:
  /// **'A font maps the cells of its texture to characters. Stelaris only allows characters of the Unicode Private Use Area for this. Unicode leaves these characters without meaning, so a custom glyph never replaces a letter, digit or emoji that players type or see in chat.'**
  String get font_char_info_intro;

  /// No description provided for @font_char_info_areas_title.
  ///
  /// In en, this message translates to:
  /// **'Private Use Areas'**
  String get font_char_info_areas_title;

  /// No description provided for @font_char_info_areas.
  ///
  /// In en, this message translates to:
  /// **'There are three areas: E000–F8FF with 6,400 characters, and the planes 15 (F0000–FFFFD) and 16 (100000–10FFFD) with about 65,000 characters each. Minecraft supports all three.'**
  String get font_char_info_areas;

  /// No description provided for @font_char_info_input_title.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get font_char_info_input_title;

  /// No description provided for @font_char_info_input.
  ///
  /// In en, this message translates to:
  /// **'The characters have no visible shape outside the game, so you type and see them as hex code points, separated by spaces: E000 E001 E002. A code point has 4 to 6 hex digits.'**
  String get font_char_info_input;

  /// No description provided for @font_char_info_rows_title.
  ///
  /// In en, this message translates to:
  /// **'One line per row'**
  String get font_char_info_rows_title;

  /// No description provided for @font_char_info_rows.
  ///
  /// In en, this message translates to:
  /// **'Each line stands for one row of the texture grid, from left to right, and the lines go from top to bottom. Minecraft cuts the texture into cells by the number of lines and their length, so all lines must have the same length. A texture with 3×2 icons needs 2 lines of 3 code points, a strip of 6 icons on top of each other needs 6 lines of 1 code point.'**
  String get font_char_info_rows;

  /// No description provided for @font_char_length.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 code point} other{{count} code points}}'**
  String font_char_length(int count);

  /// No description provided for @font_char_length_deviates.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 code point} other{{count} code points}}, the other lines have {expected}'**
  String font_char_length_deviates(int count, int expected);

  /// No description provided for @font_char_rows_differ.
  ///
  /// In en, this message translates to:
  /// **'The lines have different lengths ({lengths} code points). Minecraft rejects a font whose lines differ in length, give them all the same number of code points.'**
  String font_char_rows_differ(String lengths);

  /// No description provided for @tab_components.
  ///
  /// In en, this message translates to:
  /// **'Components'**
  String get tab_components;

  /// No description provided for @component_add_title.
  ///
  /// In en, this message translates to:
  /// **'Add component'**
  String get component_add_title;

  /// No description provided for @component_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search components or categories'**
  String get component_search_hint;

  /// No description provided for @component_search_in.
  ///
  /// In en, this message translates to:
  /// **'Search in {category}'**
  String component_search_in(String category);

  /// No description provided for @component_filter_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter by category'**
  String get component_filter_tooltip;

  /// No description provided for @component_search_empty.
  ///
  /// In en, this message translates to:
  /// **'No component matches the search.'**
  String get component_search_empty;

  /// No description provided for @component_category_only.
  ///
  /// In en, this message translates to:
  /// **'Only show {category}'**
  String component_category_only(String category);

  /// No description provided for @component_all_categories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get component_all_categories;

  /// No description provided for @component_default_label.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get component_default_label;

  /// No description provided for @component_default_tooltip.
  ///
  /// In en, this message translates to:
  /// **'The material has this component by default'**
  String get component_default_tooltip;

  /// No description provided for @component_overrides_default.
  ///
  /// In en, this message translates to:
  /// **'{category} · overrides the default'**
  String component_overrides_default(String category);

  /// No description provided for @enchantment_page_title.
  ///
  /// In en, this message translates to:
  /// **'Enchantments ({count})'**
  String enchantment_page_title(int count);

  /// No description provided for @component_page_title.
  ///
  /// In en, this message translates to:
  /// **'Components ({count})'**
  String component_page_title(int count);

  /// No description provided for @component_empty_header.
  ///
  /// In en, this message translates to:
  /// **'No components yet'**
  String get component_empty_header;

  /// No description provided for @component_empty_body.
  ///
  /// In en, this message translates to:
  /// **'Add a component to change how the item behaves, e.g. food or a tool.'**
  String get component_empty_body;

  /// No description provided for @component_delete_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete component'**
  String get component_delete_tooltip;

  /// No description provided for @component_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete component'**
  String get component_delete_title;

  /// No description provided for @component_delete_header.
  ///
  /// In en, this message translates to:
  /// **'Delete {name} from the item?'**
  String component_delete_header(String name);

  /// No description provided for @component_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown component'**
  String get component_unknown;

  /// No description provided for @component_not_in_catalog.
  ///
  /// In en, this message translates to:
  /// **'{key} is not in the component catalog'**
  String component_not_in_catalog(String key);

  /// No description provided for @component_summary_set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get component_summary_set;

  /// No description provided for @component_summary_entries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String component_summary_entries(int count);

  /// No description provided for @component_not_editable.
  ///
  /// In en, this message translates to:
  /// **'Not editable yet'**
  String get component_not_editable;

  /// No description provided for @component_not_editable_type.
  ///
  /// In en, this message translates to:
  /// **'not editable yet ({type}).'**
  String component_not_editable_type(String type);

  /// No description provided for @component_no_value.
  ///
  /// In en, this message translates to:
  /// **'This component has no value. Adding it to the item is enough.'**
  String get component_no_value;

  /// No description provided for @component_field_enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get component_field_enabled;

  /// No description provided for @component_field_color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get component_field_color;

  /// No description provided for @component_field_entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get component_field_entries;

  /// No description provided for @component_field_more.
  ///
  /// In en, this message translates to:
  /// **'More fields'**
  String get component_field_more;

  /// No description provided for @component_field_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove {label}'**
  String component_field_remove(String label);

  /// No description provided for @component_key_helper.
  ///
  /// In en, this message translates to:
  /// **'Key from the {registry} registry'**
  String component_key_helper(String registry);

  /// No description provided for @component_key_required.
  ///
  /// In en, this message translates to:
  /// **'A key is required'**
  String get component_key_required;

  /// No description provided for @component_key_invalid.
  ///
  /// In en, this message translates to:
  /// **'Expected a key like minecraft:stone'**
  String get component_key_invalid;

  /// No description provided for @component_tag_mode_keys.
  ///
  /// In en, this message translates to:
  /// **'Keys'**
  String get component_tag_mode_keys;

  /// No description provided for @component_tag_mode_tag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get component_tag_mode_tag;

  /// No description provided for @component_tag_helper.
  ///
  /// In en, this message translates to:
  /// **'Tag from the {registry} registry'**
  String component_tag_helper(String registry);

  /// No description provided for @component_tag_required.
  ///
  /// In en, this message translates to:
  /// **'A tag is required'**
  String get component_tag_required;

  /// No description provided for @component_tag_invalid.
  ///
  /// In en, this message translates to:
  /// **'Expected a tag like #minecraft:logs'**
  String get component_tag_invalid;

  /// No description provided for @component_value_required.
  ///
  /// In en, this message translates to:
  /// **'A value is required'**
  String get component_value_required;

  /// No description provided for @component_not_a_number.
  ///
  /// In en, this message translates to:
  /// **'Not a number'**
  String get component_not_a_number;

  /// No description provided for @component_range_min.
  ///
  /// In en, this message translates to:
  /// **'At least {min}'**
  String component_range_min(String min);

  /// No description provided for @component_range_max.
  ///
  /// In en, this message translates to:
  /// **'At most {max}'**
  String component_range_max(String max);

  /// No description provided for @component_range_between.
  ///
  /// In en, this message translates to:
  /// **'Between {min} and {max}'**
  String component_range_between(String min, String max);

  /// No description provided for @component_color_invalid.
  ///
  /// In en, this message translates to:
  /// **'Expected #RRGGBB'**
  String get component_color_invalid;

  /// No description provided for @component_entry_add.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get component_entry_add;

  /// No description provided for @component_entry_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove entry'**
  String get component_entry_remove;

  /// No description provided for @component_entries_empty.
  ///
  /// In en, this message translates to:
  /// **'No entries'**
  String get component_entries_empty;

  /// No description provided for @minimessage_bold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get minimessage_bold;

  /// No description provided for @minimessage_italic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get minimessage_italic;

  /// No description provided for @minimessage_underline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get minimessage_underline;

  /// No description provided for @minimessage_strikethrough.
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get minimessage_strikethrough;

  /// No description provided for @minimessage_color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get minimessage_color;

  /// No description provided for @minimessage_gradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get minimessage_gradient;

  /// No description provided for @minimessage_gradient_pick.
  ///
  /// In en, this message translates to:
  /// **'Pick color {index} of {count}'**
  String minimessage_gradient_pick(int index, int count);

  /// No description provided for @minimessage_gradient_colors.
  ///
  /// In en, this message translates to:
  /// **'{count} colors'**
  String minimessage_gradient_colors(int count);

  /// No description provided for @minimessage_hex_hint.
  ///
  /// In en, this message translates to:
  /// **'#ff00aa'**
  String get minimessage_hex_hint;

  /// No description provided for @minimessage_hex_apply.
  ///
  /// In en, this message translates to:
  /// **'Use this color'**
  String get minimessage_hex_apply;

  /// No description provided for @minimessage_hex_invalid.
  ///
  /// In en, this message translates to:
  /// **'A hex color like #ff00aa'**
  String get minimessage_hex_invalid;

  /// No description provided for @minimessage_preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get minimessage_preview;

  /// No description provided for @minimessage_rainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow'**
  String get minimessage_rainbow;

  /// No description provided for @minimessage_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear formatting'**
  String get minimessage_clear;

  /// No description provided for @minimessage_guide_title.
  ///
  /// In en, this message translates to:
  /// **'MiniMessage tags'**
  String get minimessage_guide_title;

  /// No description provided for @minimessage_guide_color.
  ///
  /// In en, this message translates to:
  /// **'A named color like red or gold, or a hex color like #ff00aa.'**
  String get minimessage_guide_color;

  /// No description provided for @minimessage_guide_decoration.
  ///
  /// In en, this message translates to:
  /// **'Bold, italic, underlined and strikethrough. Close with </b>, or turn off inside a block with <!b>.'**
  String get minimessage_guide_decoration;

  /// No description provided for @minimessage_guide_gradient.
  ///
  /// In en, this message translates to:
  /// **'A gradient over two or more colors.'**
  String get minimessage_guide_gradient;

  /// No description provided for @minimessage_guide_rainbow.
  ///
  /// In en, this message translates to:
  /// **'The colors of the rainbow over the text.'**
  String get minimessage_guide_rainbow;

  /// No description provided for @minimessage_guide_reset.
  ///
  /// In en, this message translates to:
  /// **'Ends all colors and formatting at once.'**
  String get minimessage_guide_reset;

  /// No description provided for @book_title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get book_title;

  /// No description provided for @book_author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get book_author;

  /// No description provided for @book_generation.
  ///
  /// In en, this message translates to:
  /// **'Generation'**
  String get book_generation;

  /// No description provided for @book_generation_original.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get book_generation_original;

  /// No description provided for @book_generation_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy of original'**
  String get book_generation_copy;

  /// No description provided for @book_generation_copy_of_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy of a copy'**
  String get book_generation_copy_of_copy;

  /// No description provided for @book_generation_tattered.
  ///
  /// In en, this message translates to:
  /// **'Tattered'**
  String get book_generation_tattered;

  /// No description provided for @book_page_of.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {count}'**
  String book_page_of(int page, int count);

  /// No description provided for @book_page_previous.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get book_page_previous;

  /// No description provided for @book_page_next.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get book_page_next;

  /// No description provided for @book_page_add.
  ///
  /// In en, this message translates to:
  /// **'Add a page after this one'**
  String get book_page_add;

  /// No description provided for @book_page_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove this page'**
  String get book_page_remove;

  /// No description provided for @book_pages_empty.
  ///
  /// In en, this message translates to:
  /// **'The book has no pages yet.'**
  String get book_pages_empty;

  /// No description provided for @book_page_first.
  ///
  /// In en, this message translates to:
  /// **'Add the first page'**
  String get book_page_first;

  /// No description provided for @book_preview.
  ///
  /// In en, this message translates to:
  /// **'How the page looks'**
  String get book_preview;

  /// No description provided for @book_advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get book_advanced;

  /// No description provided for @book_filtered_title.
  ///
  /// In en, this message translates to:
  /// **'Title for the chat filter'**
  String get book_filtered_title;

  /// No description provided for @book_filtered_page.
  ///
  /// In en, this message translates to:
  /// **'Page for the chat filter'**
  String get book_filtered_page;

  /// No description provided for @book_filtered_hint.
  ///
  /// In en, this message translates to:
  /// **'Shown instead to players with the chat filter on. Empty uses the normal one.'**
  String get book_filtered_hint;

  /// No description provided for @book_resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get book_resolved;

  /// No description provided for @book_resolved_hint.
  ///
  /// In en, this message translates to:
  /// **'The text is final, the game doesn\'t fill in selectors or scores when the book is opened.'**
  String get book_resolved_hint;

  /// No description provided for @edit_card_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get edit_card_placeholder;

  /// No description provided for @edit_card_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit {label}'**
  String edit_card_edit(String label);

  /// No description provided for @font_section_source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get font_section_source;

  /// No description provided for @font_section_metrics.
  ///
  /// In en, this message translates to:
  /// **'Metrics'**
  String get font_section_metrics;

  /// No description provided for @font_hint_provider.
  ///
  /// In en, this message translates to:
  /// **'The provider type, e.g. bitmap'**
  String get font_hint_provider;

  /// No description provided for @font_hint_texture.
  ///
  /// In en, this message translates to:
  /// **'A texture of the project, chosen or uploaded'**
  String get font_hint_texture;

  /// No description provided for @font_texture_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get font_texture_loading;

  /// No description provided for @font_texture_missing.
  ///
  /// In en, this message translates to:
  /// **'The texture could not be loaded'**
  String get font_texture_missing;

  /// No description provided for @texture_preview_failed.
  ///
  /// In en, this message translates to:
  /// **'The texture could not be shown'**
  String get texture_preview_failed;

  /// No description provided for @font_hint_ascent.
  ///
  /// In en, this message translates to:
  /// **'Pixels above the baseline, at most the height'**
  String get font_hint_ascent;

  /// No description provided for @font_hint_height.
  ///
  /// In en, this message translates to:
  /// **'Height of a glyph in pixels, 8 by default'**
  String get font_hint_height;

  /// No description provided for @sound_section_general.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get sound_section_general;

  /// No description provided for @sound_hint_key.
  ///
  /// In en, this message translates to:
  /// **'A sound key, e.g. entity.player.hurt or custom:ui/click'**
  String get sound_hint_key;

  /// No description provided for @sound_hint_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Shown to players with subtitles on, e.g. Player hurts'**
  String get sound_hint_subtitle;

  /// No description provided for @sound_source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sound_source;

  /// No description provided for @sound_hint_source.
  ///
  /// In en, this message translates to:
  /// **'The volume slider in the sound options that controls it'**
  String get sound_hint_source;

  /// No description provided for @sound_minimum_value.
  ///
  /// In en, this message translates to:
  /// **'Minimum value'**
  String get sound_minimum_value;

  /// No description provided for @sound_hint_minimum_value.
  ///
  /// In en, this message translates to:
  /// **'The lowest value the sound event accepts, from 0 to 1'**
  String get sound_hint_minimum_value;

  /// No description provided for @advancement_section_display.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get advancement_section_display;

  /// No description provided for @advancement_section_text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get advancement_section_text;

  /// No description provided for @advancement_section_position.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get advancement_section_position;

  /// No description provided for @advancement_hint_material.
  ///
  /// In en, this message translates to:
  /// **'The icon, a material like minecraft:diamond'**
  String get advancement_hint_material;

  /// No description provided for @advancement_hint_frame.
  ///
  /// In en, this message translates to:
  /// **'Task and goal show a green description, challenge a purple one'**
  String get advancement_hint_frame;

  /// No description provided for @attribute_section_values.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get attribute_section_values;

  /// No description provided for @attribute_section_client.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get attribute_section_client;

  /// No description provided for @attribute_hint_minimum.
  ///
  /// In en, this message translates to:
  /// **'The lowest value, at most the default value'**
  String get attribute_hint_minimum;

  /// No description provided for @attribute_hint_default.
  ///
  /// In en, this message translates to:
  /// **'The base value, between the minimum and the maximum'**
  String get attribute_hint_default;

  /// No description provided for @attribute_hint_maximum.
  ///
  /// In en, this message translates to:
  /// **'The highest value, greater than 0 and at least the default value'**
  String get attribute_hint_maximum;

  /// No description provided for @attribute_hint_translation_key.
  ///
  /// In en, this message translates to:
  /// **'Translates the name, e.g. attribute.name.max_health'**
  String get attribute_hint_translation_key;

  /// No description provided for @validation_attribute_minimum_above_default.
  ///
  /// In en, this message translates to:
  /// **'At most the default value ({value})'**
  String validation_attribute_minimum_above_default(String value);

  /// No description provided for @validation_attribute_default_below_minimum.
  ///
  /// In en, this message translates to:
  /// **'At least the minimum value ({value})'**
  String validation_attribute_default_below_minimum(String value);

  /// No description provided for @validation_attribute_default_above_maximum.
  ///
  /// In en, this message translates to:
  /// **'At most the maximum value ({value})'**
  String validation_attribute_default_above_maximum(String value);

  /// No description provided for @validation_attribute_maximum_below_default.
  ///
  /// In en, this message translates to:
  /// **'At least the default value ({value})'**
  String validation_attribute_maximum_below_default(String value);

  /// No description provided for @asset_preview_reset_view.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get asset_preview_reset_view;

  /// No description provided for @asset_preview_auto_rotate.
  ///
  /// In en, this message translates to:
  /// **'Auto-rotate'**
  String get asset_preview_auto_rotate;

  /// No description provided for @asset_preview_reduced_detail.
  ///
  /// In en, this message translates to:
  /// **'Reduced detail'**
  String get asset_preview_reduced_detail;

  /// No description provided for @asset_preview_unsupported.
  ///
  /// In en, this message translates to:
  /// **'Not shown: {parts}'**
  String asset_preview_unsupported(String parts);

  /// No description provided for @asset_preview_unavailable.
  ///
  /// In en, this message translates to:
  /// **'The 3D preview is not available on this platform.'**
  String get asset_preview_unavailable;

  /// No description provided for @asset_preview_failed.
  ///
  /// In en, this message translates to:
  /// **'The model could not be shown.'**
  String get asset_preview_failed;

  /// No description provided for @item_model_preview_title.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get item_model_preview_title;

  /// No description provided for @asset_picker_key.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get asset_picker_key;

  /// No description provided for @asset_picker_kind_model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get asset_picker_kind_model;

  /// No description provided for @asset_picker_kind_bbmodel.
  ///
  /// In en, this message translates to:
  /// **'Blockbench model'**
  String get asset_picker_kind_bbmodel;

  /// No description provided for @asset_library_kind_texture.
  ///
  /// In en, this message translates to:
  /// **'Texture'**
  String get asset_library_kind_texture;

  /// No description provided for @asset_library_kind_sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get asset_library_kind_sound;

  /// No description provided for @asset_upload_drop.
  ///
  /// In en, this message translates to:
  /// **'Drag a file here or {browse}'**
  String asset_upload_drop(String browse);

  /// No description provided for @asset_upload_browse.
  ///
  /// In en, this message translates to:
  /// **'browse'**
  String get asset_upload_browse;

  /// No description provided for @asset_upload_drop_now.
  ///
  /// In en, this message translates to:
  /// **'Drop to add the file'**
  String get asset_upload_drop_now;

  /// No description provided for @asset_upload_formats.
  ///
  /// In en, this message translates to:
  /// **'PNG textures, model JSON or Blockbench models (.bbmodel)'**
  String get asset_upload_formats;

  /// No description provided for @asset_upload_change.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get asset_upload_change;

  /// No description provided for @asset_upload_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove the file'**
  String get asset_upload_remove;

  /// No description provided for @asset_upload_now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get asset_upload_now;

  /// No description provided for @asset_upload_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get asset_upload_new;

  /// No description provided for @asset_upload_file_details.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {size}'**
  String asset_upload_file_details(String kind, String size);

  /// No description provided for @asset_upload_unsupported_file.
  ///
  /// In en, this message translates to:
  /// **'Only .png, .json and .bbmodel files can be uploaded.'**
  String get asset_upload_unsupported_file;

  /// No description provided for @asset_upload_formats_models.
  ///
  /// In en, this message translates to:
  /// **'Model JSON or Blockbench models (.bbmodel)'**
  String get asset_upload_formats_models;

  /// No description provided for @asset_upload_formats_texture.
  ///
  /// In en, this message translates to:
  /// **'PNG textures'**
  String get asset_upload_formats_texture;

  /// No description provided for @asset_upload_unsupported_models.
  ///
  /// In en, this message translates to:
  /// **'Only .json and .bbmodel files can be uploaded here.'**
  String get asset_upload_unsupported_models;

  /// No description provided for @asset_upload_unsupported_texture.
  ///
  /// In en, this message translates to:
  /// **'Only .png files can be uploaded here.'**
  String get asset_upload_unsupported_texture;

  /// No description provided for @asset_upload_formats_sound.
  ///
  /// In en, this message translates to:
  /// **'Mono Ogg Vorbis sounds (.ogg)'**
  String get asset_upload_formats_sound;

  /// No description provided for @asset_upload_unsupported_sound.
  ///
  /// In en, this message translates to:
  /// **'Only .ogg files can be uploaded here.'**
  String get asset_upload_unsupported_sound;

  /// No description provided for @asset_upload_read_failed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read.'**
  String get asset_upload_read_failed;

  /// No description provided for @asset_upload_too_large.
  ///
  /// In en, this message translates to:
  /// **'{name} has {size}, a file may have at most {max}.'**
  String asset_upload_too_large(String name, String size, String max);

  /// No description provided for @asset_upload_progress.
  ///
  /// In en, this message translates to:
  /// **'Uploading … {percent}%'**
  String asset_upload_progress(int percent);

  /// No description provided for @asset_upload_starting.
  ///
  /// In en, this message translates to:
  /// **'Uploading …'**
  String get asset_upload_starting;

  /// No description provided for @asset_upload_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel upload'**
  String get asset_upload_cancel;

  /// No description provided for @texture_preview_too_large.
  ///
  /// In en, this message translates to:
  /// **'No preview for a texture of {width} × {height} pixels'**
  String texture_preview_too_large(int width, int height);

  /// No description provided for @asset_upload_key_helper.
  ///
  /// In en, this message translates to:
  /// **'The path in the resource pack, e.g. {example}'**
  String asset_upload_key_helper(String example);

  /// No description provided for @asset_upload_key_empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a key.'**
  String get asset_upload_key_empty;

  /// No description provided for @asset_upload_key_no_namespace.
  ///
  /// In en, this message translates to:
  /// **'Start the key with a namespace, e.g. {namespace}:'**
  String asset_upload_key_no_namespace(String namespace);

  /// No description provided for @asset_upload_key_bad_namespace.
  ///
  /// In en, this message translates to:
  /// **'The namespace may only contain a-z, 0-9, _, . and -.'**
  String get asset_upload_key_bad_namespace;

  /// No description provided for @asset_upload_key_bad_path.
  ///
  /// In en, this message translates to:
  /// **'The path may only contain a-z, 0-9, _, ., - and /.'**
  String get asset_upload_key_bad_path;

  /// No description provided for @asset_upload_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get asset_upload_name;

  /// No description provided for @asset_upload_name_helper.
  ///
  /// In en, this message translates to:
  /// **'How the asset is shown in Stelaris'**
  String get asset_upload_name_helper;

  /// No description provided for @asset_upload_name_empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get asset_upload_name_empty;

  /// No description provided for @asset_picker_title.
  ///
  /// In en, this message translates to:
  /// **'Choose a model'**
  String get asset_picker_title;

  /// No description provided for @asset_picker_title_texture.
  ///
  /// In en, this message translates to:
  /// **'Choose a texture'**
  String get asset_picker_title_texture;

  /// No description provided for @asset_picker_title_sound.
  ///
  /// In en, this message translates to:
  /// **'Choose a sound'**
  String get asset_picker_title_sound;

  /// No description provided for @asset_pick_model_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose a model from the project'**
  String get asset_pick_model_tooltip;

  /// No description provided for @asset_picker_choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get asset_picker_choose;

  /// No description provided for @asset_picker_empty.
  ///
  /// In en, this message translates to:
  /// **'This project has no models yet.'**
  String get asset_picker_empty;

  /// No description provided for @asset_picker_empty_texture.
  ///
  /// In en, this message translates to:
  /// **'This project has no textures yet.'**
  String get asset_picker_empty_texture;

  /// No description provided for @asset_picker_empty_sound.
  ///
  /// In en, this message translates to:
  /// **'This project has no sounds yet.'**
  String get asset_picker_empty_sound;

  /// No description provided for @asset_picker_load_failed.
  ///
  /// In en, this message translates to:
  /// **'The models could not be loaded.'**
  String get asset_picker_load_failed;

  /// No description provided for @asset_picker_load_failed_texture.
  ///
  /// In en, this message translates to:
  /// **'The textures could not be loaded.'**
  String get asset_picker_load_failed_texture;

  /// No description provided for @asset_picker_load_failed_sound.
  ///
  /// In en, this message translates to:
  /// **'The sounds could not be loaded.'**
  String get asset_picker_load_failed_sound;

  /// No description provided for @asset_picker_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get asset_picker_retry;

  /// No description provided for @asset_picker_upload_action.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get asset_picker_upload_action;

  /// No description provided for @asset_picker_replace.
  ///
  /// In en, this message translates to:
  /// **'Upload new version'**
  String get asset_picker_replace;

  /// No description provided for @asset_picker_replaced.
  ///
  /// In en, this message translates to:
  /// **'Stored a new version of {name}.'**
  String asset_picker_replaced(String name);

  /// No description provided for @asset_picker_tab_existing.
  ///
  /// In en, this message translates to:
  /// **'Choose existing'**
  String get asset_picker_tab_existing;

  /// No description provided for @asset_picker_tab_upload.
  ///
  /// In en, this message translates to:
  /// **'Upload new'**
  String get asset_picker_tab_upload;

  /// No description provided for @asset_picker_search.
  ///
  /// In en, this message translates to:
  /// **'Search by name or key'**
  String get asset_picker_search;

  /// No description provided for @asset_picker_search_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear the search'**
  String get asset_picker_search_clear;

  /// No description provided for @asset_picker_no_match.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches the search.'**
  String get asset_picker_no_match;

  /// No description provided for @asset_picker_back.
  ///
  /// In en, this message translates to:
  /// **'Back to the list'**
  String get asset_picker_back;

  /// No description provided for @asset_picker_back_out.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get asset_picker_back_out;

  /// No description provided for @asset_upload_replace_title.
  ///
  /// In en, this message translates to:
  /// **'New version of {name}'**
  String asset_upload_replace_title(String name);

  /// No description provided for @asset_upload_replace_hint.
  ///
  /// In en, this message translates to:
  /// **'The file replaces the one stored under {key}, wherever it is used.'**
  String asset_upload_replace_hint(String key);

  /// No description provided for @asset_upload_replace_conflict.
  ///
  /// In en, this message translates to:
  /// **'{name} was changed meanwhile. Go back to see the stored version.'**
  String asset_upload_replace_conflict(String name);

  /// No description provided for @asset_picker_texture_uploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded the texture {key}. Only models can be chosen for an item.'**
  String asset_picker_texture_uploaded(String key);

  /// No description provided for @asset_models_title.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get asset_models_title;

  /// No description provided for @asset_models_no_project.
  ///
  /// In en, this message translates to:
  /// **'Choose a project to see its models.'**
  String get asset_models_no_project;

  /// No description provided for @asset_models_no_matches.
  ///
  /// In en, this message translates to:
  /// **'No model matches the search.'**
  String get asset_models_no_matches;

  /// No description provided for @asset_textures_title.
  ///
  /// In en, this message translates to:
  /// **'Textures'**
  String get asset_textures_title;

  /// No description provided for @asset_textures_no_project.
  ///
  /// In en, this message translates to:
  /// **'Choose a project to see its textures.'**
  String get asset_textures_no_project;

  /// No description provided for @asset_textures_empty.
  ///
  /// In en, this message translates to:
  /// **'This project has no textures yet. Upload one to get started.'**
  String get asset_textures_empty;

  /// No description provided for @asset_textures_count_filtered.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total}'**
  String asset_textures_count_filtered(int shown, int total);

  /// No description provided for @asset_textures_no_matches.
  ///
  /// In en, this message translates to:
  /// **'No texture matches the search.'**
  String get asset_textures_no_matches;

  /// No description provided for @asset_textures_none_unused.
  ///
  /// In en, this message translates to:
  /// **'Every texture is in use.'**
  String get asset_textures_none_unused;

  /// No description provided for @asset_textures_load_failed.
  ///
  /// In en, this message translates to:
  /// **'The textures could not be loaded.'**
  String get asset_textures_load_failed;

  /// No description provided for @asset_textures_upload_title.
  ///
  /// In en, this message translates to:
  /// **'Upload a texture'**
  String get asset_textures_upload_title;

  /// No description provided for @asset_picker_choose_files.
  ///
  /// In en, this message translates to:
  /// **'choose files'**
  String get asset_picker_choose_files;

  /// No description provided for @asset_picker_already_stored.
  ///
  /// In en, this message translates to:
  /// **'{file} is already in the project as {name}'**
  String asset_picker_already_stored(String file, String name);

  /// No description provided for @asset_picker_already_stored_many.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One file was already in the project} other{{count} files were already in the project}}'**
  String asset_picker_already_stored_many(int count);

  /// No description provided for @asset_textures_picker_drop_hint.
  ///
  /// In en, this message translates to:
  /// **'Drop .png files anywhere here to store them under {key}, or'**
  String asset_textures_picker_drop_hint(String key);

  /// No description provided for @asset_textures_picker_skipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One file skipped, only .png is supported} other{{count} files skipped, only .png is supported}}'**
  String asset_textures_picker_skipped(int count);

  /// No description provided for @asset_textures_picker_drop.
  ///
  /// In en, this message translates to:
  /// **'Drop .png files to upload them'**
  String get asset_textures_picker_drop;

  /// No description provided for @asset_textures_drop_rejected.
  ///
  /// In en, this message translates to:
  /// **'Only .png files'**
  String get asset_textures_drop_rejected;

  /// No description provided for @asset_textures_picker_filter.
  ///
  /// In en, this message translates to:
  /// **'Filter & sort'**
  String get asset_textures_picker_filter;

  /// No description provided for @asset_textures_picker_sort_key.
  ///
  /// In en, this message translates to:
  /// **'Key (A–Z)'**
  String get asset_textures_picker_sort_key;

  /// No description provided for @asset_textures_picker_sort_edited.
  ///
  /// In en, this message translates to:
  /// **'Edited (newest first)'**
  String get asset_textures_picker_sort_edited;

  /// No description provided for @asset_textures_picker_update.
  ///
  /// In en, this message translates to:
  /// **'Update…'**
  String get asset_textures_picker_update;

  /// No description provided for @asset_textures_picker_preview_show.
  ///
  /// In en, this message translates to:
  /// **'Show preview'**
  String get asset_textures_picker_preview_show;

  /// No description provided for @asset_textures_picker_preview_hide.
  ///
  /// In en, this message translates to:
  /// **'Hide preview'**
  String get asset_textures_picker_preview_hide;

  /// No description provided for @asset_textures_picker_also_used.
  ///
  /// In en, this message translates to:
  /// **'Also used in {uses}. They show the new version too.'**
  String asset_textures_picker_also_used(String uses);

  /// No description provided for @asset_textures_used_in.
  ///
  /// In en, this message translates to:
  /// **'Used in'**
  String get asset_textures_used_in;

  /// No description provided for @asset_textures_unused_filter.
  ///
  /// In en, this message translates to:
  /// **'Unused'**
  String get asset_textures_unused_filter;

  /// No description provided for @asset_textures_unused.
  ///
  /// In en, this message translates to:
  /// **'Not used anywhere yet.'**
  String get asset_textures_unused;

  /// No description provided for @asset_textures_usages_failed.
  ///
  /// In en, this message translates to:
  /// **'Where the texture is used could not be loaded.'**
  String get asset_textures_usages_failed;

  /// No description provided for @asset_textures_usages_failed_short.
  ///
  /// In en, this message translates to:
  /// **'Uses could not be loaded'**
  String get asset_textures_usages_failed_short;

  /// No description provided for @asset_textures_usages_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get asset_textures_usages_retry;

  /// No description provided for @asset_textures_usage_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not used} =1{Used once} other{Used {count} times}}'**
  String asset_textures_usage_count(int count);

  /// No description provided for @asset_textures_used_resource_icon.
  ///
  /// In en, this message translates to:
  /// **'Resource pack icon'**
  String get asset_textures_used_resource_icon;

  /// No description provided for @asset_textures_used_data_icon.
  ///
  /// In en, this message translates to:
  /// **'Data pack icon'**
  String get asset_textures_used_data_icon;

  /// No description provided for @asset_textures_same_key.
  ///
  /// In en, this message translates to:
  /// **'{name} has the same key, so models use that texture instead of this one.'**
  String asset_textures_same_key(String name);

  /// No description provided for @asset_textures_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get asset_textures_delete;

  /// No description provided for @asset_textures_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String asset_textures_delete_title(String name);

  /// No description provided for @asset_textures_delete_warning.
  ///
  /// In en, this message translates to:
  /// **'Fonts and pack icons using it lose this texture, and models referring to its key miss it. This can\'t be undone.'**
  String get asset_textures_delete_warning;

  /// No description provided for @asset_textures_extracted_from.
  ///
  /// In en, this message translates to:
  /// **'From {model}'**
  String asset_textures_extracted_from(String model);

  /// No description provided for @asset_models_empty.
  ///
  /// In en, this message translates to:
  /// **'This project has no models yet. Upload one to get started.'**
  String get asset_models_empty;

  /// No description provided for @asset_models_load_failed.
  ///
  /// In en, this message translates to:
  /// **'The models could not be loaded.'**
  String get asset_models_load_failed;

  /// No description provided for @asset_models_upload_title.
  ///
  /// In en, this message translates to:
  /// **'Upload a model'**
  String get asset_models_upload_title;

  /// No description provided for @asset_models_missing_tooltip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 texture of this model is missing} other{{count} textures of this model are missing}}'**
  String asset_models_missing_tooltip(int count);

  /// No description provided for @asset_model_info.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get asset_model_info;

  /// No description provided for @asset_model_kind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get asset_model_kind;

  /// No description provided for @asset_model_file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get asset_model_file;

  /// No description provided for @asset_model_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get asset_model_size;

  /// No description provided for @asset_model_changed.
  ///
  /// In en, this message translates to:
  /// **'Last change'**
  String get asset_model_changed;

  /// No description provided for @asset_model_used_by.
  ///
  /// In en, this message translates to:
  /// **'Used by'**
  String get asset_model_used_by;

  /// No description provided for @asset_model_used_by_none.
  ///
  /// In en, this message translates to:
  /// **'No item uses this model yet.'**
  String get asset_model_used_by_none;

  /// No description provided for @asset_model_used_by_failed.
  ///
  /// In en, this message translates to:
  /// **'The items could not be loaded.'**
  String get asset_model_used_by_failed;

  /// No description provided for @asset_model_textures.
  ///
  /// In en, this message translates to:
  /// **'Textures'**
  String get asset_model_textures;

  /// No description provided for @asset_model_textures_none.
  ///
  /// In en, this message translates to:
  /// **'This model refers to no textures.'**
  String get asset_model_textures_none;

  /// No description provided for @asset_model_texture_missing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get asset_model_texture_missing;

  /// No description provided for @asset_model_texture_embedded.
  ///
  /// In en, this message translates to:
  /// **'Embedded in the Blockbench model'**
  String get asset_model_texture_embedded;

  /// No description provided for @asset_model_texture_also_in.
  ///
  /// In en, this message translates to:
  /// **'Also in: {models}'**
  String asset_model_texture_also_in(String models);

  /// No description provided for @asset_upload_key_fixed.
  ///
  /// In en, this message translates to:
  /// **'The model refers to this key, so the texture is stored under it.'**
  String get asset_upload_key_fixed;

  /// No description provided for @asset_model_texture_upload_title.
  ///
  /// In en, this message translates to:
  /// **'Upload the missing texture'**
  String get asset_model_texture_upload_title;

  /// No description provided for @asset_models_from_texture.
  ///
  /// In en, this message translates to:
  /// **'New from texture'**
  String get asset_models_from_texture;

  /// No description provided for @asset_models_from_texture_title.
  ///
  /// In en, this message translates to:
  /// **'New model from a texture'**
  String get asset_models_from_texture_title;

  /// No description provided for @asset_model_texture_present.
  ///
  /// In en, this message translates to:
  /// **'Texture'**
  String get asset_model_texture_present;

  /// No description provided for @asset_model_texture_upload_hint.
  ///
  /// In en, this message translates to:
  /// **'Click to upload it'**
  String get asset_model_texture_upload_hint;

  /// No description provided for @asset_model_update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get asset_model_update;

  /// No description provided for @asset_model_updated.
  ///
  /// In en, this message translates to:
  /// **'{name} was updated.'**
  String asset_model_updated(String name);

  /// No description provided for @asset_model_update_conflict.
  ///
  /// In en, this message translates to:
  /// **'{name} was changed in the meantime. The page now shows the current version, check it and update again.'**
  String asset_model_update_conflict(String name);

  /// No description provided for @asset_model_revisions.
  ///
  /// In en, this message translates to:
  /// **'Versions'**
  String get asset_model_revisions;

  /// No description provided for @asset_model_revisions_title.
  ///
  /// In en, this message translates to:
  /// **'Versions of {name}'**
  String asset_model_revisions_title(String name);

  /// No description provided for @asset_model_revisions_failed.
  ///
  /// In en, this message translates to:
  /// **'The versions could not be loaded.'**
  String get asset_model_revisions_failed;

  /// No description provided for @asset_model_revision.
  ///
  /// In en, this message translates to:
  /// **'Version {number}'**
  String asset_model_revision(int number);

  /// No description provided for @asset_model_revision_current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get asset_model_revision_current;

  /// No description provided for @asset_model_revision_download.
  ///
  /// In en, this message translates to:
  /// **'Download this version'**
  String get asset_model_revision_download;

  /// No description provided for @asset_model_revision_restore.
  ///
  /// In en, this message translates to:
  /// **'Restore this version'**
  String get asset_model_revision_restore;

  /// No description provided for @asset_model_revision_restore_title.
  ///
  /// In en, this message translates to:
  /// **'Restore version {number}?'**
  String asset_model_revision_restore_title(int number);

  /// No description provided for @asset_model_revision_restore_body.
  ///
  /// In en, this message translates to:
  /// **'The file of version {number} becomes the current file of {name}. This adds a new version, so the current file stays in the list.'**
  String asset_model_revision_restore_body(int number, String name);

  /// No description provided for @asset_model_revision_restore_action.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get asset_model_revision_restore_action;

  /// No description provided for @asset_model_revision_restored.
  ///
  /// In en, this message translates to:
  /// **'Version {number} of {name} was restored.'**
  String asset_model_revision_restored(int number, String name);

  /// No description provided for @asset_model_revision_conflict.
  ///
  /// In en, this message translates to:
  /// **'{name} was changed in the meantime. The page now shows the current version, check it and restore again.'**
  String asset_model_revision_conflict(String name);

  /// No description provided for @asset_model_missing_notice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 texture of this model is missing.} other{{count} textures of this model are missing.}} Upload {count, plural, =1{it} other{them}} from the textures below.'**
  String asset_model_missing_notice(int count);

  /// No description provided for @navigation_group_assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get navigation_group_assets;

  /// No description provided for @navigation_group_runtime.
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get navigation_group_runtime;

  /// No description provided for @navigation_group_build.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get navigation_group_build;

  /// No description provided for @navigation_attributes.
  ///
  /// In en, this message translates to:
  /// **'Attributes'**
  String get navigation_attributes;

  /// No description provided for @navigation_items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get navigation_items;

  /// No description provided for @navigation_advancements.
  ///
  /// In en, this message translates to:
  /// **'Advancements'**
  String get navigation_advancements;

  /// No description provided for @navigation_fonts.
  ///
  /// In en, this message translates to:
  /// **'Fonts'**
  String get navigation_fonts;

  /// No description provided for @navigation_sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get navigation_sound;

  /// No description provided for @navigation_blockstates.
  ///
  /// In en, this message translates to:
  /// **'Blockstates'**
  String get navigation_blockstates;

  /// No description provided for @navigation_expressions.
  ///
  /// In en, this message translates to:
  /// **'Expressions'**
  String get navigation_expressions;

  /// No description provided for @navigation_functions.
  ///
  /// In en, this message translates to:
  /// **'Functions'**
  String get navigation_functions;

  /// No description provided for @navigation_models.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get navigation_models;

  /// No description provided for @navigation_textures.
  ///
  /// In en, this message translates to:
  /// **'Textures'**
  String get navigation_textures;

  /// No description provided for @navigation_generator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get navigation_generator;

  /// No description provided for @expression_preview_title.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get expression_preview_title;

  /// No description provided for @expression_preview_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy the full value'**
  String get expression_preview_copy;

  /// No description provided for @expression_preview_reset_values.
  ///
  /// In en, this message translates to:
  /// **'Reset to the stored test values'**
  String get expression_preview_reset_values;

  /// No description provided for @expression_preview_value_not_saved.
  ///
  /// In en, this message translates to:
  /// **'Only for the preview, not saved'**
  String get expression_preview_value_not_saved;

  /// No description provided for @expression_preview_no_project.
  ///
  /// In en, this message translates to:
  /// **'Select a project to see the result.'**
  String get expression_preview_no_project;

  /// No description provided for @expression_preview_missing_values.
  ///
  /// In en, this message translates to:
  /// **'Give a test value to {names} to see the result.'**
  String expression_preview_missing_values(String names);

  /// No description provided for @generator_demo_banner.
  ///
  /// In en, this message translates to:
  /// **'Demo data: the releases, publishes and downloads on this page are simulated, not real.'**
  String get generator_demo_banner;

  /// No description provided for @generator_branch_label.
  ///
  /// In en, this message translates to:
  /// **'vulpes-base branch'**
  String get generator_branch_label;

  /// No description provided for @generator_branches_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading the vulpes-base branches…'**
  String get generator_branches_loading;

  /// No description provided for @generator_branches_failed.
  ///
  /// In en, this message translates to:
  /// **'The vulpes-base branches could not be loaded.'**
  String get generator_branches_failed;

  /// No description provided for @generator_branches_empty.
  ///
  /// In en, this message translates to:
  /// **'No vulpes-base branch is available.'**
  String get generator_branches_empty;

  /// No description provided for @generator_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get generator_retry;

  /// No description provided for @generator_tab_local.
  ///
  /// In en, this message translates to:
  /// **'Test locally'**
  String get generator_tab_local;

  /// No description provided for @generator_tab_publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get generator_tab_publish;

  /// No description provided for @generator_tab_versions.
  ///
  /// In en, this message translates to:
  /// **'Published versions'**
  String get generator_tab_versions;

  /// No description provided for @generator_no_project.
  ///
  /// In en, this message translates to:
  /// **'Select a project to use the generator.'**
  String get generator_no_project;

  /// No description provided for @generator_local_description.
  ///
  /// In en, this message translates to:
  /// **'Download the generated code of this project on the selected vulpes-base branch and try it before publishing.'**
  String get generator_local_description;

  /// No description provided for @generator_local_download.
  ///
  /// In en, this message translates to:
  /// **'Download {filename}'**
  String generator_local_download(String filename);

  /// No description provided for @generator_local_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved {filename}.'**
  String generator_local_saved(String filename);

  /// No description provided for @generator_download_failed.
  ///
  /// In en, this message translates to:
  /// **'The local build could not be downloaded.'**
  String get generator_download_failed;

  /// No description provided for @generator_publish_description.
  ///
  /// In en, this message translates to:
  /// **'Publish the generated code as a new version, compiled against the selected vulpes-base branch.'**
  String get generator_publish_description;

  /// No description provided for @generator_channel_release.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get generator_channel_release;

  /// No description provided for @generator_channel_snapshot.
  ///
  /// In en, this message translates to:
  /// **'Snapshot'**
  String get generator_channel_snapshot;

  /// No description provided for @generator_bump_current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get generator_bump_current;

  /// No description provided for @generator_bump_major.
  ///
  /// In en, this message translates to:
  /// **'Major'**
  String get generator_bump_major;

  /// No description provided for @generator_bump_minor.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get generator_bump_minor;

  /// No description provided for @generator_bump_patch.
  ///
  /// In en, this message translates to:
  /// **'Patch'**
  String get generator_bump_patch;

  /// No description provided for @generator_bump_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get generator_bump_custom;

  /// No description provided for @generator_custom_label.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get generator_custom_label;

  /// No description provided for @generator_custom_hint.
  ///
  /// In en, this message translates to:
  /// **'X.Y.Z'**
  String get generator_custom_hint;

  /// No description provided for @generator_custom_malformed.
  ///
  /// In en, this message translates to:
  /// **'Enter the version as X.Y.Z, for example 1.2.3.'**
  String get generator_custom_malformed;

  /// No description provided for @generator_custom_published.
  ///
  /// In en, this message translates to:
  /// **'{version} is already published. A release cannot be published twice.'**
  String generator_custom_published(String version);

  /// No description provided for @generator_publish_custom_button.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get generator_publish_custom_button;

  /// No description provided for @generator_publish_button.
  ///
  /// In en, this message translates to:
  /// **'Publish {version}'**
  String generator_publish_button(String version);

  /// No description provided for @generator_publish_versions_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading the published versions to propose the next one…'**
  String get generator_publish_versions_loading;

  /// No description provided for @generator_publish_versions_failed.
  ///
  /// In en, this message translates to:
  /// **'The next version is proposed from the published versions, which could not be loaded.'**
  String get generator_publish_versions_failed;

  /// No description provided for @generator_publish_unreadable.
  ///
  /// In en, this message translates to:
  /// **'The published version \"{version}\" cannot be read, so no next version can be proposed. Publishing is disabled.'**
  String generator_publish_unreadable(String version);

  /// No description provided for @generator_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Publish {version}?'**
  String generator_confirm_title(String version);

  /// No description provided for @generator_confirm_body.
  ///
  /// In en, this message translates to:
  /// **'This publishes {version} as a {channel}, compiled against the vulpes-base branch {branch}.'**
  String generator_confirm_body(String version, String channel, String branch);

  /// No description provided for @generator_confirm_replace.
  ///
  /// In en, this message translates to:
  /// **'{version} is already published. Publishing replaces the existing {version}.'**
  String generator_confirm_replace(String version);

  /// No description provided for @generator_publish_success.
  ///
  /// In en, this message translates to:
  /// **'Published {version}'**
  String generator_publish_success(String version);

  /// No description provided for @generator_result_coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get generator_result_coordinates;

  /// No description provided for @generator_result_revision.
  ///
  /// In en, this message translates to:
  /// **'Revision'**
  String get generator_result_revision;

  /// No description provided for @generator_result_base.
  ///
  /// In en, this message translates to:
  /// **'vulpes-base commit'**
  String get generator_result_base;

  /// No description provided for @generator_result_gradle.
  ///
  /// In en, this message translates to:
  /// **'Gradle dependency'**
  String get generator_result_gradle;

  /// No description provided for @generator_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get generator_copy;

  /// No description provided for @generator_copy_commit.
  ///
  /// In en, this message translates to:
  /// **'Copy the full commit'**
  String get generator_copy_commit;

  /// No description provided for @generator_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to the clipboard.'**
  String get generator_copied;

  /// No description provided for @generator_publish_conflict.
  ///
  /// In en, this message translates to:
  /// **'{version} is already published. The published versions have been reloaded, so the proposal moves on to the next free version.'**
  String generator_publish_conflict(String version);

  /// No description provided for @generator_publish_rejected.
  ///
  /// In en, this message translates to:
  /// **'The generated code does not compile against the selected vulpes-base branch. Nothing was published.'**
  String get generator_publish_rejected;

  /// No description provided for @generator_publish_truncated.
  ///
  /// In en, this message translates to:
  /// **'Only the first 100 errors are shown.'**
  String get generator_publish_truncated;

  /// No description provided for @generator_publish_failed.
  ///
  /// In en, this message translates to:
  /// **'The version could not be published.'**
  String get generator_publish_failed;

  /// No description provided for @generator_error_status.
  ///
  /// In en, this message translates to:
  /// **'Status {status}'**
  String generator_error_status(String status);

  /// No description provided for @generator_error_network.
  ///
  /// In en, this message translates to:
  /// **'The generator could not be reached.'**
  String get generator_error_network;

  /// No description provided for @generator_error_unavailable.
  ///
  /// In en, this message translates to:
  /// **'The generator could not reach a service it needs: the backend, vulpes-base or the Maven repository.'**
  String get generator_error_unavailable;

  /// No description provided for @generator_versions_description.
  ///
  /// In en, this message translates to:
  /// **'The releases and snapshots this project has published, newest first.'**
  String get generator_versions_description;

  /// No description provided for @generator_versions_empty.
  ///
  /// In en, this message translates to:
  /// **'This project has not published a version yet.'**
  String get generator_versions_empty;

  /// No description provided for @generator_versions_unavailable.
  ///
  /// In en, this message translates to:
  /// **'The Maven repository cannot be read right now.'**
  String get generator_versions_unavailable;

  /// No description provided for @generator_versions_failed.
  ///
  /// In en, this message translates to:
  /// **'The published versions could not be loaded.'**
  String get generator_versions_failed;

  /// No description provided for @generator_versions_download.
  ///
  /// In en, this message translates to:
  /// **'Download {version} as a local build'**
  String generator_versions_download(String version);

  /// No description provided for @generator_versions_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy the Gradle line'**
  String get generator_versions_copy;

  /// No description provided for @generator_local_title.
  ///
  /// In en, this message translates to:
  /// **'Local build'**
  String get generator_local_title;

  /// No description provided for @generator_publish_title.
  ///
  /// In en, this message translates to:
  /// **'Next version'**
  String get generator_publish_title;

  /// No description provided for @generator_publish_latest.
  ///
  /// In en, this message translates to:
  /// **'Latest release: {version}'**
  String generator_publish_latest(String version);

  /// No description provided for @generator_publish_first.
  ///
  /// In en, this message translates to:
  /// **'No release yet, so this is the first one.'**
  String get generator_publish_first;

  /// No description provided for @generator_publish_republish.
  ///
  /// In en, this message translates to:
  /// **'Publishes {version} again and replaces it.'**
  String generator_publish_republish(String version);

  /// No description provided for @generator_publish_no_snapshot.
  ///
  /// In en, this message translates to:
  /// **'No snapshot is published yet, so there is nothing to republish.'**
  String get generator_publish_no_snapshot;

  /// No description provided for @generator_publish_outcome_title.
  ///
  /// In en, this message translates to:
  /// **'Last publish'**
  String get generator_publish_outcome_title;

  /// No description provided for @generator_versions_title.
  ///
  /// In en, this message translates to:
  /// **'Published versions'**
  String get generator_versions_title;

  /// No description provided for @generator_versions_empty_hint.
  ///
  /// In en, this message translates to:
  /// **'Publish a release or snapshot on the Publish tab.'**
  String get generator_versions_empty_hint;

  /// No description provided for @generator_no_project_hint.
  ///
  /// In en, this message translates to:
  /// **'The generator works on the project selected in the top bar.'**
  String get generator_no_project_hint;

  /// No description provided for @generator_local_howto_title.
  ///
  /// In en, this message translates to:
  /// **'How to use it'**
  String get generator_local_howto_title;

  /// No description provided for @generator_local_step_download.
  ///
  /// In en, this message translates to:
  /// **'Download the zip for the selected vulpes-base branch.'**
  String get generator_local_step_download;

  /// No description provided for @generator_local_step_unzip.
  ///
  /// In en, this message translates to:
  /// **'Unzip it into the project root. It creates vulpes/{project}/.'**
  String generator_local_step_unzip(String project);

  /// No description provided for @generator_local_step_build.
  ///
  /// In en, this message translates to:
  /// **'Build as usual. The Gradle plugin uses vulpes/{project}/ in place of the published version.'**
  String generator_local_step_build(String project);

  /// No description provided for @generator_local_step_remove.
  ///
  /// In en, this message translates to:
  /// **'Delete vulpes/{project}/ to build against the published version again.'**
  String generator_local_step_remove(String project);

  /// No description provided for @generator_current_title.
  ///
  /// In en, this message translates to:
  /// **'Currently published'**
  String get generator_current_title;

  /// No description provided for @generator_current_none.
  ///
  /// In en, this message translates to:
  /// **'Nothing published on this channel yet.'**
  String get generator_current_none;

  /// No description provided for @generator_channel_label.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get generator_channel_label;

  /// No description provided for @generator_bump_label.
  ///
  /// In en, this message translates to:
  /// **'Raise'**
  String get generator_bump_label;

  /// No description provided for @generator_info_title.
  ///
  /// In en, this message translates to:
  /// **'About the generator'**
  String get generator_info_title;

  /// No description provided for @generator_info_intro.
  ///
  /// In en, this message translates to:
  /// **'The generator packages the selected project for the Vulpes Gradle plugin. Every build is first compiled against a vulpes-base branch, so code that does not compile is never handed out.'**
  String get generator_info_intro;

  /// No description provided for @generator_info_local.
  ///
  /// In en, this message translates to:
  /// **'Downloads the current state of the project as a zip. Unzip it into your project root to try it with Gradle before anything is published.'**
  String get generator_info_local;

  /// No description provided for @generator_info_publish.
  ///
  /// In en, this message translates to:
  /// **'Publishes the next version to the Maven repository. A release (X.Y.Z) is final and cannot be published twice. A snapshot (X.Y.Z-SNAPSHOT) can be published again and replaces the previous one.'**
  String get generator_info_publish;

  /// No description provided for @generator_info_versions.
  ///
  /// In en, this message translates to:
  /// **'Lists every release and snapshot of the project. Each one can be downloaded as a local build, or its Gradle line copied into a build script.'**
  String get generator_info_versions;

  /// No description provided for @generator_info_demo.
  ///
  /// In en, this message translates to:
  /// **'Demo mode is on: nothing on this page reaches the generator. Set \"generatorDemo\": false in config.json to use the real one.'**
  String get generator_info_demo;

  /// No description provided for @blockstate_picker_title.
  ///
  /// In en, this message translates to:
  /// **'Choose a block'**
  String get blockstate_picker_title;

  /// No description provided for @blockstate_picker_search.
  ///
  /// In en, this message translates to:
  /// **'Search blocks'**
  String get blockstate_picker_search;

  /// No description provided for @blockstate_picker_search_in.
  ///
  /// In en, this message translates to:
  /// **'Search in {group}'**
  String blockstate_picker_search_in(String group);

  /// No description provided for @blockstate_picker_all.
  ///
  /// In en, this message translates to:
  /// **'All blocks'**
  String get blockstate_picker_all;

  /// No description provided for @blockstate_picker_filter.
  ///
  /// In en, this message translates to:
  /// **'Filter by block type'**
  String get blockstate_picker_filter;

  /// No description provided for @blockstate_picker_no_match.
  ///
  /// In en, this message translates to:
  /// **'No block matches the search.'**
  String get blockstate_picker_no_match;

  /// No description provided for @blockstate_picker_only_group.
  ///
  /// In en, this message translates to:
  /// **'Show only {group}'**
  String blockstate_picker_only_group(String group);

  /// No description provided for @blockstate_states.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 state} other{{count} states}}'**
  String blockstate_states(int count);

  /// No description provided for @blockstate_contexts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 context} other{{count} contexts}}'**
  String blockstate_contexts(int count);

  /// No description provided for @blockstate_group_stairs.
  ///
  /// In en, this message translates to:
  /// **'Stairs'**
  String get blockstate_group_stairs;

  /// No description provided for @blockstate_group_slab.
  ///
  /// In en, this message translates to:
  /// **'Slabs'**
  String get blockstate_group_slab;

  /// No description provided for @blockstate_group_fence.
  ///
  /// In en, this message translates to:
  /// **'Fences'**
  String get blockstate_group_fence;

  /// No description provided for @blockstate_group_fence_gate.
  ///
  /// In en, this message translates to:
  /// **'Fence gates'**
  String get blockstate_group_fence_gate;

  /// No description provided for @blockstate_group_wall.
  ///
  /// In en, this message translates to:
  /// **'Walls'**
  String get blockstate_group_wall;

  /// No description provided for @blockstate_group_door.
  ///
  /// In en, this message translates to:
  /// **'Doors'**
  String get blockstate_group_door;

  /// No description provided for @blockstate_group_trapdoor.
  ///
  /// In en, this message translates to:
  /// **'Trapdoors'**
  String get blockstate_group_trapdoor;

  /// No description provided for @blockstate_group_button.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get blockstate_group_button;

  /// No description provided for @blockstate_group_pressure_plate.
  ///
  /// In en, this message translates to:
  /// **'Pressure plates'**
  String get blockstate_group_pressure_plate;

  /// No description provided for @blockstate_group_sign.
  ///
  /// In en, this message translates to:
  /// **'Signs'**
  String get blockstate_group_sign;

  /// No description provided for @blockstate_group_pane.
  ///
  /// In en, this message translates to:
  /// **'Panes and bars'**
  String get blockstate_group_pane;

  /// No description provided for @blockstate_group_bed.
  ///
  /// In en, this message translates to:
  /// **'Beds'**
  String get blockstate_group_bed;

  /// No description provided for @blockstate_group_candle.
  ///
  /// In en, this message translates to:
  /// **'Candles'**
  String get blockstate_group_candle;

  /// No description provided for @blockstate_group_banner.
  ///
  /// In en, this message translates to:
  /// **'Banners'**
  String get blockstate_group_banner;

  /// No description provided for @blockstate_group_head.
  ///
  /// In en, this message translates to:
  /// **'Heads'**
  String get blockstate_group_head;

  /// No description provided for @blockstate_group_rail.
  ///
  /// In en, this message translates to:
  /// **'Rails'**
  String get blockstate_group_rail;

  /// No description provided for @blockstate_group_leaves.
  ///
  /// In en, this message translates to:
  /// **'Leaves'**
  String get blockstate_group_leaves;

  /// No description provided for @blockstate_group_pillar.
  ///
  /// In en, this message translates to:
  /// **'Logs and pillars'**
  String get blockstate_group_pillar;

  /// No description provided for @blockstate_group_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get blockstate_group_other;

  /// No description provided for @blockstate_group_none.
  ///
  /// In en, this message translates to:
  /// **'Without properties'**
  String get blockstate_group_none;

  /// No description provided for @blockstate_list_title.
  ///
  /// In en, this message translates to:
  /// **'Blockstates ({count})'**
  String blockstate_list_title(int count);

  /// No description provided for @blockstate_empty.
  ///
  /// In en, this message translates to:
  /// **'No blockstates yet.'**
  String get blockstate_empty;

  /// No description provided for @blockstate_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete blockstate'**
  String get blockstate_delete_title;

  /// No description provided for @blockstate_delete_warning.
  ///
  /// In en, this message translates to:
  /// **'Its rules are removed from the file of the block, the other contexts stay.'**
  String get blockstate_delete_warning;

  /// No description provided for @blockstate_create_title.
  ///
  /// In en, this message translates to:
  /// **'Create blockstate'**
  String get blockstate_create_title;

  /// No description provided for @blockstate_create_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get blockstate_create_name;

  /// No description provided for @blockstate_create_fixed.
  ///
  /// In en, this message translates to:
  /// **'Name and block cannot be changed afterwards.'**
  String get blockstate_create_fixed;

  /// No description provided for @blockstate_create_shared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The block already has 1 context, they share its file.} other{The block already has {count} contexts, they share its file.}} Name and block cannot be changed afterwards.'**
  String blockstate_create_shared(int count);

  /// No description provided for @blockstate_rules_title.
  ///
  /// In en, this message translates to:
  /// **'Rules ({count})'**
  String blockstate_rules_title(int count);

  /// No description provided for @blockstate_rule_add.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get blockstate_rule_add;

  /// No description provided for @blockstate_rule.
  ///
  /// In en, this message translates to:
  /// **'Rule {number}'**
  String blockstate_rule(int number);

  /// No description provided for @blockstate_rule_overlap.
  ///
  /// In en, this message translates to:
  /// **'{rule} · {count} also in {names}'**
  String blockstate_rule_overlap(String rule, int count, String names);

  /// No description provided for @blockstate_rule_any_state.
  ///
  /// In en, this message translates to:
  /// **'Every state'**
  String get blockstate_rule_any_state;

  /// No description provided for @blockstate_rule_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete rule'**
  String get blockstate_rule_delete_title;

  /// No description provided for @blockstate_rule_delete_header.
  ///
  /// In en, this message translates to:
  /// **'{rule} will be removed.'**
  String blockstate_rule_delete_header(String rule);

  /// No description provided for @blockstate_rule_split_facing.
  ///
  /// In en, this message translates to:
  /// **'Split per facing and rotate'**
  String get blockstate_rule_split_facing;

  /// No description provided for @blockstate_rule_when.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get blockstate_rule_when;

  /// No description provided for @blockstate_rule_then.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get blockstate_rule_then;

  /// No description provided for @blockstate_rule_no_properties.
  ///
  /// In en, this message translates to:
  /// **'The block has no properties.'**
  String get blockstate_rule_no_properties;

  /// No description provided for @blockstate_rule_model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get blockstate_rule_model;

  /// No description provided for @blockstate_rule_rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get blockstate_rule_rename;

  /// No description provided for @blockstate_rule_tilt.
  ///
  /// In en, this message translates to:
  /// **'Tilt (x)'**
  String get blockstate_rule_tilt;

  /// No description provided for @blockstate_rule_turn.
  ///
  /// In en, this message translates to:
  /// **'Turn (y)'**
  String get blockstate_rule_turn;

  /// No description provided for @blockstate_rule_uvlock.
  ///
  /// In en, this message translates to:
  /// **'Texture lock'**
  String get blockstate_rule_uvlock;

  /// No description provided for @blockstate_rule_uvlock_hint.
  ///
  /// In en, this message translates to:
  /// **'uvlock: the texture stays in place instead of rotating with the model'**
  String get blockstate_rule_uvlock_hint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
