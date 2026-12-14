// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get button_add => 'Add';

  @override
  String get button_add_new_line => 'Add new line';

  @override
  String get button_save => 'Save';

  @override
  String get button_apply => 'Apply';

  @override
  String get button_help => 'Help';

  @override
  String get feedback_save_success => 'Changes saved successfully';

  @override
  String get button_download => 'Download';

  @override
  String get button_back => 'Back';

  @override
  String get button_ok => 'Ok';

  @override
  String get button_yes => 'Yes';

  @override
  String get button_cancel => 'Cancel';

  @override
  String get auth_sign_in => 'Sign in';

  @override
  String get auth_sign_out => 'Sign out';

  @override
  String get auth_retry => 'Try again';

  @override
  String get auth_account => 'Account';

  @override
  String get auth_signed_in => 'Signed in';

  @override
  String get auth_no_roles => 'No roles granted';

  @override
  String auth_roles_more(int count) {
    return 'and $count more';
  }

  @override
  String get auth_sign_in_required => 'Sign in to continue.';

  @override
  String get auth_session_expired =>
      'Your session expired. Sign in again to continue.';

  @override
  String get auth_provider_unavailable =>
      'The identity provider could not be reached. Check the deployment configuration, then try again.';

  @override
  String get deferred_load_failed =>
      'This page could not be loaded. Check your connection, then try again.';

  @override
  String get deferred_load_retry => 'Try again';

  @override
  String get delete_dialog_first_line => 'Are you sure you want to delete ';

  @override
  String get delete_dialog_entry => '?';

  @override
  String get delete_dialog_irreversible => 'This action cannot be undone.';

  @override
  String get delete_dialog_type_name_before => 'To confirm, type \"';

  @override
  String get delete_dialog_type_name_after => '\" in the box below';

  @override
  String get delete_dialog_related_font =>
      'All characters that belong to this font will also be deleted.';

  @override
  String get delete_dialog_related_item =>
      'All lore entries and enchantments that belong to this item will also be deleted.';

  @override
  String get delete_dialog_related_sound =>
      'All sound files that belong to this event will also be deleted.';

  @override
  String get dialog_attribute_delete_title => 'Delete attribute';

  @override
  String get dialog_font_delete_title => 'Delete font';

  @override
  String get dialog_item_delete_title => 'Delete item';

  @override
  String get dialog_advancement_delete_title => 'Delete advancement';

  @override
  String get dialog_sound_delete_title => 'Delete sound event';

  @override
  String get dialog_expression_delete_title => 'Delete expression';

  @override
  String get dialog_attribute_create => 'Create attribute';

  @override
  String get dialog_item_create => 'Create new item';

  @override
  String get dialog_item_group_change_title => 'Group change';

  @override
  String get dialog_item_group_change_header =>
      'A change of the group will reset each selected enchantment';

  @override
  String get dialog_item_group_change_confirm => 'Do you want to proceed?';

  @override
  String get dialog_item_enchantment_title => 'Add a enchantment';

  @override
  String get dialog_item_enchantment => 'Enchantment';

  @override
  String get dialog_item_enchantment_level_edit => 'Update level';

  @override
  String get dialog_item_enchantment_delete_title => 'Delete enchantment';

  @override
  String get dialog_item_enchantment_delete_header =>
      'Are you sure you want to delete this enchantment?';

  @override
  String get dialog_item_enchantment_unsafe => 'Unsafe';

  @override
  String get dialog_item_enchantment_unsafe_hint =>
      'Allows levels above the normal maximum of the enchantment';

  @override
  String get dialog_item_lore_edit_title => 'Edit lore';

  @override
  String get dialog_item_lore_delete_title => 'Delete lore';

  @override
  String get dialog_item_lore_delete_header =>
      'Are you sure you want to delete this lore?';

  @override
  String get lore_preview_title => 'Preview';

  @override
  String lore_preview_more(int count) {
    return 'and $count more lines';
  }

  @override
  String get tooltip_lore_drag => 'Drag to reorder';

  @override
  String lore_limit_reached(int count) {
    return 'An item can have at most $count lore lines';
  }

  @override
  String get dialog_font_create_title => 'Create new font';

  @override
  String get dialog_font_char_add => 'Add character';

  @override
  String get dialog_font_char_edit => 'Edit char';

  @override
  String get dialog_font_char_delete => 'Delete char';

  @override
  String get dialog_advancement_create => 'Create new advancement';

  @override
  String get action_notes => 'Notes';

  @override
  String get notes_hint =>
      'Internal notes for your team. The first line is shown in the overview.';

  @override
  String get tab_general => 'General';

  @override
  String get tab_enchantments => 'Enchantments';

  @override
  String get tab_lore => 'Lore';

  @override
  String get tab_characters => 'Characters';

  @override
  String get tab_entries => 'Entries';

  @override
  String get tab_variables => 'Variables';

  @override
  String get card_material => 'Material';

  @override
  String get card_title => 'Title';

  @override
  String get card_frame_type => 'Frame type';

  @override
  String get card_ascent => 'Ascent';

  @override
  String get card_height => 'Height';

  @override
  String get card_attribute_default_value => 'Default value';

  @override
  String get card_attribute_maximum_value => 'Maximum value';

  @override
  String get card_attribute_minimum_value => 'Minimum value';

  @override
  String get card_attribute_synced => 'Synced';

  @override
  String get card_attribute_translation_key => 'Translation key';

  @override
  String get tooltip_attribute_synced => 'Sends the value to the client';

  @override
  String get card_font_provider => 'Provider';

  @override
  String get card_font_texture => 'Texture';

  @override
  String get card_description => 'Description';

  @override
  String get card_advancement_parent => 'Parent';

  @override
  String get card_advancement_background => 'Background';

  @override
  String get card_advancement_x => 'Position X';

  @override
  String get card_advancement_y => 'Position Y';

  @override
  String get card_advancement_show_toast => 'Show toast';

  @override
  String get card_advancement_announce_to_chat => 'Announce to chat';

  @override
  String get card_advancement_hidden => 'Hidden';

  @override
  String get advancement_parent_none => 'None (root)';

  @override
  String get tooltip_advancement_parent =>
      'A root advancement opens its own tab';

  @override
  String get tooltip_advancement_background =>
      'The background texture of the tab';

  @override
  String get advancement_hint_x =>
      'The horizontal position in the advancement tree';

  @override
  String get advancement_hint_y =>
      'The vertical position in the advancement tree';

  @override
  String get tooltip_advancement_hidden =>
      'Hidden until the advancement is achieved';

  @override
  String get label_level => 'Level';

  @override
  String item_level(int level) {
    return 'Level $level';
  }

  @override
  String item_level_max(int level, int max) {
    return 'Level $level / $max';
  }

  @override
  String get tooltip_delete => 'Delete';

  @override
  String get tooltip_sound_play => 'Play';

  @override
  String get tooltip_sound_stop => 'Stop';

  @override
  String get tooltip_line_count => 'Current line count';

  @override
  String get tooltip_item_group => 'Change the group of an item';

  @override
  String get tooltip_item_enchantment_all_set =>
      'All enchantments has been set for this group!';

  @override
  String get empty_data_header => 'No data selected';

  @override
  String get empty_data_subHeader => 'Please create or selected a model';

  @override
  String get empty_data_no_enchantments => 'No enchantments added yet';

  @override
  String get input_validation_material =>
      'The material starts not with minecraft:';

  @override
  String get error_card_empty => 'The value can\'t be empty';

  @override
  String get settings_section_account => 'Account';

  @override
  String get settings_section_appearance => 'Appearance';

  @override
  String get settings_section_about => 'About';

  @override
  String get settings_reset => 'Reset';

  @override
  String get settings_account_signed_out => 'No one is signed in.';

  @override
  String get settings_theme_mode_title => 'Theme';

  @override
  String get settings_theme_mode_subtitle =>
      'Follow the system or fix the brightness';

  @override
  String get settings_theme_mode_system => 'System';

  @override
  String get settings_theme_mode_light => 'Light';

  @override
  String get settings_theme_mode_dark => 'Dark';

  @override
  String get settings_color_title => 'Color';

  @override
  String get settings_color_subtitle => 'The base color of the app';

  @override
  String get settings_color_blue => 'Blue';

  @override
  String get settings_color_indigo => 'Indigo';

  @override
  String get settings_color_teal => 'Teal';

  @override
  String get settings_color_green => 'Green';

  @override
  String get settings_color_amber => 'Amber';

  @override
  String get settings_color_orange => 'Orange';

  @override
  String get settings_color_red => 'Red';

  @override
  String get settings_color_pink => 'Pink';

  @override
  String get settings_item_font_title => 'Font size';

  @override
  String get settings_item_font_subtitle =>
      'Adjust the text size throughout the app';

  @override
  String get settings_font_preview =>
      'The quick brown fox jumps over the lazy dog.';

  @override
  String settings_font_scale_value(int percent) {
    return '$percent%';
  }

  @override
  String get settings_accessibility_title => 'Accessibility';

  @override
  String get settings_misc_license_header => 'Third-party software licenses';

  @override
  String get settings_misc_license_body =>
      'This application uses the following open-source libraries.';

  @override
  String get settings_misc_version_header => 'App version';

  @override
  String get settings_misc_version_body =>
      'Currently installed version of Stelaris';

  @override
  String get settings_about_issues_title => 'Issues';

  @override
  String get settings_about_issues_body => 'Report a bug or suggest a feature';

  @override
  String get settings_about_help_title => 'Help';

  @override
  String get settings_about_help_body => 'Explore the wiki for assistance';

  @override
  String settings_end_tile_footer(String year, String heart) {
    return '© $year Onelitefeather • Made with $heart by the team';
  }

  @override
  String get welcome_to_stelaris => 'Welcome to Stelaris';

  @override
  String get project_selection_title => 'Select project';

  @override
  String get project_selection_empty_title => 'No projects found';

  @override
  String get project_selection_empty_subtitle =>
      'Get started by creating your first project.';

  @override
  String get project_selection_open_button => 'Open project';

  @override
  String get project_selection_unavailable_title => 'Server not reachable';

  @override
  String get project_selection_unavailable_message =>
      'Stelaris could not reach its server. Check that the backend is running, then try again.';

  @override
  String get project_selection_unavailable_retry => 'Try again';

  @override
  String get project_selection_loading_label => 'Loading projects';

  @override
  String get project_selection_refresh_tooltip => 'Refresh projects';

  @override
  String get dialog_project_create_title => 'Create new project';

  @override
  String get dialog_project_display_name => 'Display name';

  @override
  String get dialog_project_key => 'Key / Namespace';

  @override
  String get dialog_project_description => 'Description';

  @override
  String get dialog_project_url => 'Project URL';

  @override
  String get dialog_project_docu_url => 'Documentation URL';

  @override
  String get dialog_project_labor => 'Labor / Experimental';

  @override
  String get dialog_project_create_button => 'Create';

  @override
  String get project_choice_title => 'Active project';

  @override
  String get dialog_project_switch_title => 'Switch project?';

  @override
  String get dialog_project_switch_hint =>
      'Loaded items, fonts, advancements, attributes, sound events and expressions will be reset.';

  @override
  String get dialog_project_switch_confirm => 'Switch project';

  @override
  String get dialog_project_edit_title => 'Edit project';

  @override
  String get dialog_project_edit_button => 'Save';

  @override
  String get dialog_project_key_readonly_hint =>
      'Project key cannot be changed after creation';

  @override
  String get dialog_project_display_name_hint => 'e.g. My Awesome Project';

  @override
  String get dialog_project_key_hint => 'e.g. my_project';

  @override
  String get dialog_project_tab_project => 'Project';

  @override
  String get dialog_project_tab_pack_meta => 'Pack';

  @override
  String get pack_meta_description => 'Description';

  @override
  String get pack_meta_min_format_major => 'Min format';

  @override
  String get pack_meta_max_format_major => 'Max format';

  @override
  String get pack_meta_format_minor => 'Minor';

  @override
  String get pack_meta_format_minor_any => 'any';

  @override
  String get pack_meta_formats => 'Supported formats';

  @override
  String get pack_meta_formats_hint =>
      'An empty max minor allows any minor version.';

  @override
  String get pack_icon_none => 'No icon';

  @override
  String pack_icon_size(int width, int height) {
    return '$width × $height px';
  }

  @override
  String get pack_icon_hint =>
      'A square PNG of 16 × 16, 32 × 32, 64 × 64 … pixels';

  @override
  String get pack_icon_choose => 'Choose icon';

  @override
  String get pack_icon_change => 'Change icon';

  @override
  String get pack_icon_remove => 'Remove icon';

  @override
  String get pack_icon_not_png => 'The file is no PNG';

  @override
  String get pack_icon_not_square => 'The icon must be square';

  @override
  String get pack_icon_not_power_of_two =>
      'The size must be 16, 32, 64 … pixels';

  @override
  String get pack_icon_too_small => 'The icon must be at least 16 × 16 pixels';

  @override
  String get pack_icon_asset_name => 'Pack icon';

  @override
  String project_created(String name) {
    return 'Project $name created';
  }

  @override
  String get project_created_set_up_pack => 'Set up pack';

  @override
  String get pack_meta_load_failed => 'The pack.mcmeta could not be loaded';

  @override
  String get pack_meta_retry => 'Try again';

  @override
  String get validation_pack_meta_description_required =>
      'Description is required';

  @override
  String get validation_pack_meta_format_required => 'Required';

  @override
  String get validation_pack_meta_format_number => 'Not a number ≥ 0';

  @override
  String get validation_pack_meta_format_range => 'Below the min format';

  @override
  String get project_selection_edit_tooltip => 'Edit project';

  @override
  String get dialog_sound_create => 'Create new sound event';

  @override
  String get dialog_expression_create => 'Create new expression';

  @override
  String get expression_section_formula => 'Formula';

  @override
  String get expression_field_expression => 'Expression';

  @override
  String get expression_rendered_formula_label => 'Rendered formula';

  @override
  String get expression_hint_expression =>
      'An EvalEx formula, e.g. a * 2 + sqrt(b). Use + - * / ^ %, comparisons, && || ! for logic (not and/or), functions such as MAX, MIN, ROUND or IF, and the variables declared on the Variables tab.';

  @override
  String expression_operator_alias(String text, String alias) {
    return '$text, also written $alias';
  }

  @override
  String get expression_operator_group_arithmetic => 'Arithmetic';

  @override
  String get expression_operator_group_comparison => 'Comparison';

  @override
  String get expression_operator_group_logic => 'Logic';

  @override
  String get expression_operator_group_other => 'Other operators';

  @override
  String get expression_toolbar_punctuation => 'Parentheses and comma';

  @override
  String get expression_hint_expression_short =>
      'An EvalEx formula, e.g. a * 2 + sqrt(b).';

  @override
  String get expression_hint_expression_more => 'More about formulas';

  @override
  String get expression_formula_variables_label => 'Insert a variable';

  @override
  String get expression_formula_variables_empty =>
      'No variables yet. Declare them on the Variables tab to insert and suggest them here.';

  @override
  String get expression_toolbar_parenthesis =>
      'Parenthesis, wraps the selection';

  @override
  String get expression_toolbar_comma =>
      'Separates the arguments of a function';

  @override
  String expression_operator_tooltip(String kind, int precedence) {
    return '$kind, precedence $precedence';
  }

  @override
  String get expression_operator_kind_infix => 'Infix';

  @override
  String get expression_operator_kind_prefix => 'Prefix';

  @override
  String get expression_operator_kind_postfix => 'Postfix';

  @override
  String get expression_operator_kind_other => 'Operator';

  @override
  String get expression_functions_title => 'Functions and constants';

  @override
  String get expression_insert_function => 'Insert function';

  @override
  String get expression_functions_search_label =>
      'Search functions and constants';

  @override
  String get expression_functions_unavailable =>
      'Functions and constants load from the backend. They are unavailable right now, the formula can still be typed.';

  @override
  String get expression_functions_empty_search => 'Nothing matches the search.';

  @override
  String get expression_functions_group_basic => 'Basic';

  @override
  String get expression_functions_group_string => 'Text';

  @override
  String get expression_functions_group_date_time => 'Date and time';

  @override
  String get expression_functions_group_trigonometric => 'Trigonometric';

  @override
  String get expression_functions_group_other => 'Other';

  @override
  String get expression_functions_group_constants => 'Constants';

  @override
  String get expression_functions_all_groups => 'All groups';

  @override
  String get expression_functions_filter_tooltip => 'Filter by group';

  @override
  String expression_functions_search_in(String group) {
    return 'Search in $group';
  }

  @override
  String expression_functions_group_only(String group) {
    return 'Only show $group';
  }

  @override
  String expression_suggestion_constant(String value) {
    return 'Constant $value';
  }

  @override
  String get expression_suggestion_function => 'Function';

  @override
  String get expression_variables_empty_header => 'No variables yet';

  @override
  String get expression_variables_empty_subheader =>
      'Add a variable for each name the expression reads.';

  @override
  String get expression_variable_add_title => 'Add variable';

  @override
  String get expression_variable_edit_title => 'Edit variable';

  @override
  String get expression_variable_delete_title => 'Delete variable';

  @override
  String get expression_variable_name_label => 'Name';

  @override
  String get expression_variable_name_hint => 'e.g. radius';

  @override
  String get expression_variable_name_invalid =>
      'Start with a letter or underscore, then use only letters, digits and underscores';

  @override
  String expression_variable_name_duplicate(String name) {
    return 'A variable named $name already exists';
  }

  @override
  String get expression_variable_type_label => 'Type';

  @override
  String get expression_variable_type_number => 'Number';

  @override
  String get expression_variable_type_boolean => 'Boolean';

  @override
  String get expression_variable_type_string => 'String';

  @override
  String get expression_variable_test_value_label => 'Test value';

  @override
  String get expression_variable_test_value_hint =>
      'Optional, the value it is tried with';

  @override
  String get expression_variable_test_value_none => 'None';

  @override
  String get expression_variable_no_test_value => 'No test value';

  @override
  String get expression_preview_section_variables => 'Variables';

  @override
  String get expression_preview_no_variables =>
      'This expression reads no variables.';

  @override
  String get expression_preview_empty_hint =>
      'Write an expression on the General tab to evaluate it.';

  @override
  String get expression_preview_result_label => 'Result';

  @override
  String get expression_preview_error =>
      'The expression could not be evaluated. Try again.';

  @override
  String get expression_validation_valid => 'Valid formula';

  @override
  String expression_validation_undefined(String names) {
    return 'Not declared: $names';
  }

  @override
  String get expression_validation_declare => 'Declare';

  @override
  String get expression_validation_declare_all => 'Declare all';

  @override
  String get dialog_expression_function_delete_title => 'Delete function';

  @override
  String get dialog_expression_function_create => 'Create new function';

  @override
  String get dialog_expression_function_identifier_label =>
      'Called in formulas as';

  @override
  String get dialog_expression_function_identifier_note =>
      'Can be changed later on the General tab';

  @override
  String get tab_parameters => 'Parameters';

  @override
  String get tab_interface => 'Interface';

  @override
  String get expression_function_command_create => 'New function';

  @override
  String get expression_function_palette_kind => 'Functions';

  @override
  String get expression_function_group_project => 'Project';

  @override
  String get expression_function_section_signature => 'Signature';

  @override
  String get expression_function_section_body => 'Formula';

  @override
  String get expression_function_section_stub => 'Test stub (optional)';

  @override
  String get expression_function_stub_hint =>
      'An interface is implemented by the game runtime. The stub is only evaluated in the preview in Stelaris and is not part of the generated interface.';

  @override
  String get expression_function_field_name => 'Name';

  @override
  String get expression_function_field_name_hint =>
      'The name formulas call the function by in game';

  @override
  String get expression_function_name_invalid =>
      'Start with a letter or underscore, then use only letters, digits and underscores';

  @override
  String get expression_function_field_kind => 'Kind';

  @override
  String get expression_function_kind_formula => 'Formula';

  @override
  String get expression_function_kind_interface => 'Interface';

  @override
  String get expression_function_kind_formula_hint =>
      'The body is an EvalEx formula over the parameters. It may call built-in functions and other functions of the project.';

  @override
  String get expression_function_kind_interface_hint =>
      'The game runtime implements this function. Only its signature is used, and a Java interface is generated from it.';

  @override
  String get expression_function_field_return_type => 'Return type';

  @override
  String get expression_function_return_number => 'Number';

  @override
  String get expression_function_return_boolean => 'Boolean';

  @override
  String get expression_function_return_string => 'String';

  @override
  String get expression_function_parameter_add_title => 'Add parameter';

  @override
  String get expression_function_parameter_edit_title => 'Edit parameter';

  @override
  String get expression_function_parameter_delete_title => 'Delete parameter';

  @override
  String get expression_function_parameters_empty_header => 'No parameters yet';

  @override
  String get expression_function_parameters_empty_subheader =>
      'Add a parameter for each value the function takes.';

  @override
  String get expression_function_preview_parameters => 'Parameters';

  @override
  String get expression_function_preview_no_parameters =>
      'This function takes no parameters.';

  @override
  String get expression_function_preview_empty_hint =>
      'Write a body to see its result.';

  @override
  String get expression_function_preview_interface_hint =>
      'The game runtime implements this function. Write a test stub to try it here.';

  @override
  String get expression_function_interface_formula_header =>
      'Formulas have no interface';

  @override
  String get expression_function_interface_formula_subheader =>
      'Only an interface function appears in the generated Java source. A formula is evaluated by the backend.';

  @override
  String get expression_function_interface_no_project =>
      'Select a project to see its generated interface.';

  @override
  String get expression_function_interface_title => 'Generated Java interface';

  @override
  String get expression_function_interface_copy => 'Copy source';

  @override
  String get expression_function_interface_error =>
      'The interface could not be loaded.';

  @override
  String get expression_function_interface_retry => 'Try again';

  @override
  String get expression_variable_unused => 'Not used in the formula';

  @override
  String get dialog_model_key_label => 'Key';

  @override
  String get dialog_model_key_hint => 'e.g. my_entry';

  @override
  String get dialog_model_name_label => 'Name';

  @override
  String get dialog_model_name_hint => 'e.g. My Entry';

  @override
  String get dialog_model_preview_label => 'NamespacedKey Preview';

  @override
  String get dialog_model_create_button => 'Create';

  @override
  String get tooltip_more_actions => 'More actions';

  @override
  String get menu_item_info => 'Info';

  @override
  String get menu_item_edit_notes => 'Edit notes';

  @override
  String get menu_item_copy => 'Copy';

  @override
  String get dialog_item_copy => 'Copy item';

  @override
  String get dialog_font_copy => 'Copy font';

  @override
  String get dialog_sound_copy => 'Copy sound event';

  @override
  String get dialog_advancement_copy => 'Copy advancement';

  @override
  String get dialog_attribute_copy => 'Copy attribute';

  @override
  String get dialog_model_copy_button => 'Copy';

  @override
  String get dialog_model_copy_project_label => 'Target project';

  @override
  String get dialog_model_copy_relations_label => 'Copy along';

  @override
  String get copy_relation_lore => 'Lore';

  @override
  String get copy_relation_flags => 'Flags';

  @override
  String get copy_relation_enchantments => 'Enchantments';

  @override
  String get copy_relation_sources => 'Sources';

  @override
  String get copy_relation_chars => 'Characters';

  @override
  String get dialog_model_copy_name_suffix => ' (Copy)';

  @override
  String get dialog_model_copy_key_suffix => '-copy';

  @override
  String get copy_success => 'Copied';

  @override
  String copy_success_other_project(String project) {
    return 'Copied to $project';
  }

  @override
  String get copy_switch_project => 'Switch project';

  @override
  String notes_edit_in_overview(String menu) {
    return 'To edit the notes, open $menu on the overview card and choose Edit notes.';
  }

  @override
  String get tooltip_notes_present => 'Has notes';

  @override
  String dialog_notes_title(String name) {
    return 'Notes for $name';
  }

  @override
  String get dialog_model_info_id_label => 'ID';

  @override
  String get dialog_model_info_created_label => 'Created';

  @override
  String get dialog_model_info_modified_label => 'Modified';

  @override
  String get button_close => 'Close';

  @override
  String get tooltip_copy_to_clipboard => 'Copy to clipboard';

  @override
  String get snackbar_copied_to_clipboard => 'Copied to clipboard';

  @override
  String get snackbar_project_not_found =>
      'This link points to a project that no longer exists or that you can\'t access.';

  @override
  String get snackbar_model_not_found =>
      'This link points to something that no longer exists or that you can\'t access.';

  @override
  String get snackbar_link_copied => 'Link copied';

  @override
  String get action_copy_link => 'Copy link';

  @override
  String get gate_opening_project => 'Opening project…';

  @override
  String get gate_opening_attribute => 'Opening attribute…';

  @override
  String get gate_opening_item => 'Opening item…';

  @override
  String get gate_opening_advancement => 'Opening advancement…';

  @override
  String get gate_opening_font => 'Opening font…';

  @override
  String get gate_opening_sound => 'Opening sound…';

  @override
  String get gate_opening_blockstate => 'Opening blockstate…';

  @override
  String get gate_opening_expression => 'Opening expression…';

  @override
  String get gate_opening_function => 'Opening function…';

  @override
  String get command_bar_search_tooltip => 'Focus search';

  @override
  String get command_bar_filter_sort_tooltip => 'Filter & Sort';

  @override
  String get command_bar_refresh_tooltip => 'Refresh';

  @override
  String get command_palette_no_results => 'No matching commands';

  @override
  String get command_palette_group_navigation => 'Navigation';

  @override
  String get command_palette_group_interface => 'Interface';

  @override
  String get command_palette_group_backend => 'Backend';

  @override
  String command_go_to(String page) {
    return 'Go to $page';
  }

  @override
  String get command_go_to_keywords => 'navigate open page';

  @override
  String get command_go_to_projects => 'Go to project list';

  @override
  String get command_go_to_projects_keywords => 'switch change select project';

  @override
  String get command_toggle_dark_mode => 'Toggle dark mode';

  @override
  String get command_toggle_dark_mode_keywords =>
      'theme light night appearance';

  @override
  String get command_toggle_system_theme => 'Toggle system theme';

  @override
  String get command_toggle_system_theme_keywords =>
      'follow system appearance automatic';

  @override
  String get command_open_settings => 'Open settings';

  @override
  String get command_open_settings_keywords =>
      'preferences options configuration';

  @override
  String get command_open_build => 'Open build dialog';

  @override
  String get command_open_build_keywords => 'generate release download code';

  @override
  String get command_reload_list => 'Reload current list';

  @override
  String get command_reload_list_keywords => 'refresh fetch update';

  @override
  String get command_reload_list_success => 'List reloaded';

  @override
  String get command_reload_list_failure => 'Could not reload the list';

  @override
  String get command_reload_branches => 'Reload git branches';

  @override
  String get command_reload_branches_keywords => 'refresh fetch git branch';

  @override
  String get command_reload_branches_success => 'Branches reloaded';

  @override
  String get command_reload_branches_failure => 'Could not reload the branches';

  @override
  String get command_palette_group_entities => 'Entities';

  @override
  String get command_palette_group_projects => 'Projects';

  @override
  String get command_palette_group_help => 'Syntax';

  @override
  String get command_palette_mode_commands => 'Commands';

  @override
  String get command_palette_mode_commands_help => 'Run a command';

  @override
  String get command_palette_mode_entities => 'Entities';

  @override
  String get command_palette_mode_entities_help =>
      'Open an item, font, sound, advancement, attribute or expression';

  @override
  String get command_palette_mode_projects => 'Projects';

  @override
  String get command_palette_mode_projects_help => 'Switch to another project';

  @override
  String get command_palette_mode_settings => 'Settings';

  @override
  String get command_palette_mode_settings_help =>
      'Change the theme or open the settings';

  @override
  String get command_palette_mode_help => 'Help';

  @override
  String get command_palette_kind_items => 'Items';

  @override
  String get command_palette_kind_fonts => 'Fonts';

  @override
  String get command_palette_kind_sounds => 'Sounds';

  @override
  String get command_palette_kind_expressions => 'Expressions';

  @override
  String get command_palette_kind_advancements => 'Advancements';

  @override
  String get command_palette_kind_attributes => 'Attributes';

  @override
  String command_palette_aliases(String aliases) {
    return 'Also: $aliases';
  }

  @override
  String get command_palette_loaded_only =>
      'Only entries that are already loaded are searched';

  @override
  String get command_palette_searching => 'Searching…';

  @override
  String get command_palette_search_failed =>
      'The search service is unavailable; showing loaded entries';

  @override
  String command_palette_capped(int shown, int matched) {
    return '$shown of $matched shown';
  }

  @override
  String command_palette_fallback_entities(String text) {
    return 'Search entities for “$text”';
  }

  @override
  String command_palette_fallback_projects(String text) {
    return 'Search projects for “$text”';
  }

  @override
  String get command_palette_remove_mode => 'Leave this mode';

  @override
  String get command_palette_hint_commands => 'Search commands';

  @override
  String get command_palette_hint_entities =>
      'Search loaded items, fonts, sounds, advancements, attributes and expressions';

  @override
  String command_palette_hint_kind(String kind) {
    return 'Search loaded $kind';
  }

  @override
  String get command_palette_hint_projects => 'Search a project to switch to';

  @override
  String get command_palette_hint_settings => 'Search settings';

  @override
  String get command_palette_hint_help => 'Pick a mode, or type its prefix';

  @override
  String get command_palette_mode_navigation => 'Navigation';

  @override
  String get command_palette_mode_navigation_help => 'Go to a page';

  @override
  String get command_palette_hint_navigation => 'Search pages to go to';

  @override
  String get command_palette_help_keyboard => 'Keyboard';

  @override
  String get command_palette_key_move => 'Move the highlight';

  @override
  String get command_palette_key_run => 'Run the highlighted entry';

  @override
  String get command_palette_key_close => 'Close the palette';

  @override
  String get command_palette_key_leave =>
      'Leave the mode when the field is empty';

  @override
  String get command_palette_key_toggle => 'Open or close the palette';

  @override
  String get command_palette_footer_move => 'Navigate';

  @override
  String get command_palette_footer_run => 'Run';

  @override
  String get command_palette_footer_close => 'Close';

  @override
  String get command_palette_footer_help => 'Help';

  @override
  String get command_palette_footer_step_in => 'More';

  @override
  String get command_palette_footer_step_out => 'Back';

  @override
  String get command_palette_current_page => 'Current page';

  @override
  String get command_palette_group_create => 'Create';

  @override
  String command_palette_hint_section(String section) {
    return 'Search $section, or ? for more';
  }

  @override
  String command_palette_filter_list(String section, String text) {
    return 'Filter $section by “$text”';
  }

  @override
  String command_palette_show_matching(String section, String text) {
    return 'Show $section matching “$text”';
  }

  @override
  String get command_create_item => 'New item';

  @override
  String get command_create_font => 'New font';

  @override
  String get command_create_sound => 'New sound';

  @override
  String get command_create_expression => 'New expression';

  @override
  String get command_create_advancement => 'New advancement';

  @override
  String get command_create_attribute => 'New attribute';

  @override
  String get command_create_blockstate => 'New blockstate';

  @override
  String get command_create_keywords => 'create add new';

  @override
  String get command_delete_entry => 'Delete…';

  @override
  String get command_delete_keywords => 'delete remove';

  @override
  String get command_copy_link => 'Copy link to this page';

  @override
  String get command_copy_link_keywords => 'share url address clipboard';

  @override
  String get command_delete_this_item => 'Delete this item…';

  @override
  String get command_delete_this_font => 'Delete this font…';

  @override
  String get command_delete_this_sound => 'Delete this sound…';

  @override
  String get command_delete_this_expression => 'Delete this expression…';

  @override
  String get command_delete_this_advancement => 'Delete this advancement…';

  @override
  String get command_palette_key_step_in =>
      'Show the tabs of the highlighted entry';

  @override
  String get command_palette_key_step_out =>
      'Back to the list, with the cursor at the start';

  @override
  String command_palette_hint_drill(String name) {
    return '$name: pick a tab or an action';
  }

  @override
  String get sort_name_ascending => 'Name (A–Z)';

  @override
  String get sort_name_descending => 'Name (Z–A)';

  @override
  String get sort_created_newest_first => 'Created (newest first)';

  @override
  String get sort_created_oldest_first => 'Created (oldest first)';

  @override
  String get filter_attribute_has_default_value => 'Has default value';

  @override
  String get filter_attribute_has_maximum_value => 'Has maximum value';

  @override
  String get filter_attribute_synced => 'Synced';

  @override
  String get model_card_created_prefix => 'Created';

  @override
  String get model_card_edited_prefix => 'Edited';

  @override
  String get relative_time_just_now => 'Just now';

  @override
  String relative_time_minutes_ago(int count) {
    return '$count min ago';
  }

  @override
  String relative_time_hours_ago(int count) {
    return '$count h ago';
  }

  @override
  String relative_time_days_ago(int count) {
    return '$count d ago';
  }

  @override
  String get button_delete => 'Delete';

  @override
  String get button_discard => 'Discard';

  @override
  String get unsaved_dialog_title => 'Unsaved changes';

  @override
  String get unsaved_dialog_message =>
      'You have unsaved changes. Do you want to save them before leaving?';

  @override
  String get unsaved_indicator_tooltip => 'Unsaved changes';

  @override
  String get app_bar_search_close_tooltip => 'Close search';

  @override
  String get search_clear_tooltip => 'Clear search';

  @override
  String get model_page_load_failed => 'The list could not be loaded';

  @override
  String get model_page_load_failed_hint =>
      'The server did not answer. Check the connection and try again.';

  @override
  String get model_page_load_retry => 'Try again';

  @override
  String model_page_reload_failed(String reason) {
    return 'The list could not be loaded: $reason';
  }

  @override
  String get search_no_results => 'No matches';

  @override
  String get search_no_results_hint =>
      'Try another search or reset the filters.';

  @override
  String get search_reset => 'Reset search';

  @override
  String choice_edit_search_hint(String label) {
    return 'Search $label';
  }

  @override
  String get error_title => 'Error';

  @override
  String get settings_title => 'Settings';

  @override
  String get empty_data_default_header => 'No data available';

  @override
  String get empty_data_default_subheader =>
      'Use the add button to add new data!';

  @override
  String get validation_name_required => 'Name is required';

  @override
  String get validation_display_name_required => 'Display name is required';

  @override
  String get validation_key_required => 'Key is required';

  @override
  String get validation_namespace_required => 'Key / Namespace is required';

  @override
  String get validation_no_uppercase => 'Uppercase letters are not allowed';

  @override
  String get validation_no_spaces => 'Spaces are not allowed';

  @override
  String get validation_no_double_dots => 'Double dots (..) are not allowed';

  @override
  String get validation_namespace_no_colon =>
      'Colons (:) are not allowed (only the namespace part, e.g. \"my_project\")';

  @override
  String get validation_namespace_no_slash =>
      'Slashes (/) are not allowed in a namespace';

  @override
  String get validation_key_part_no_colon =>
      'Colons (:) are not allowed in the key part';

  @override
  String get validation_namespace_invalid =>
      'Invalid namespace (only lowercase letters, numbers, [._-] allowed, e.g. \"my_project\")';

  @override
  String get validation_key_part_invalid =>
      'Invalid key (only lowercase letters, numbers, [._/-] allowed, e.g. \"magic_wand\")';

  @override
  String get validation_background_invalid =>
      'Invalid texture path (e.g. \"minecraft:gui/advancements/backgrounds/stone\")';

  @override
  String get validation_sound_key_invalid =>
      'Invalid key (e.g. \"entity.player.hurt\" or \"custom:ui/click\")';

  @override
  String get validation_level_required => 'Please enter a level';

  @override
  String get validation_number_invalid => 'Please enter a valid number';

  @override
  String validation_maximum(int max) {
    return 'The maximum is $max';
  }

  @override
  String validation_max_length(int max) {
    return 'At most $max characters';
  }

  @override
  String validation_decimal_maximum(String max) {
    return 'The maximum is $max';
  }

  @override
  String validation_decimal_minimum(String min) {
    return 'The minimum is $min';
  }

  @override
  String validation_minimum(int min) {
    return 'The minimum is $min';
  }

  @override
  String get validation_positive => 'Enter a number greater than 0';

  @override
  String validation_field_required(String field) {
    return 'Enter a $field';
  }

  @override
  String get validation_integer_invalid => 'Enter a valid integer';

  @override
  String get validation_codepoint_required => 'Please enter a codepoint';

  @override
  String get validation_codepoint_invalid =>
      'Enter code points of 4 to 6 hex digits, separated by spaces (e.g. E000 E001)';

  @override
  String get validation_codepoint_private_use =>
      'Only code points of the Private Use Area are allowed (E000–F8FF, F0000–FFFFD, 100000–10FFFD)';

  @override
  String validation_font_line_too_long(int max) {
    return 'A line holds at most $max characters, code points above FFFF count twice';
  }

  @override
  String get project_description_hint => 'Brief description of the project';

  @override
  String get project_labor_toggle =>
      'Mark as laboratory / experimental project';

  @override
  String get project_badge_tooltip => 'Click to switch project';

  @override
  String get project_labor_badge => 'Labor';

  @override
  String get sound_key => 'Key';

  @override
  String get sound_subtitle => 'Subtitle';

  @override
  String get sound_file_delete_title => 'Delete file';

  @override
  String get sound_file_delete_body =>
      'The uploaded sound stays in the project.';

  @override
  String get sound_section_weight_attenuation => 'Weight & Attenuation';

  @override
  String get sound_weight => 'Weight';

  @override
  String get sound_attenuation_distance => 'Attenuation distance';

  @override
  String get sound_section_volume_pitch => 'Volume & Pitch';

  @override
  String get sound_volume => 'Volume';

  @override
  String get sound_pitch => 'Pitch';

  @override
  String get sound_name => 'Name';

  @override
  String get sound_name_hint => 'Enter your sound name';

  @override
  String get sound_preload => 'Preload';

  @override
  String get sound_create => 'Create sound';

  @override
  String get sound_edit => 'Edit sound';

  @override
  String get sound_type_file => 'File';

  @override
  String get sound_type_event => 'Event';

  @override
  String sound_play_unavailable(String key) {
    return 'There is no audio for $key in this project';
  }

  @override
  String get sound_play_failed => 'The sound could not be played';

  @override
  String get sound_player_previous => 'Previous file';

  @override
  String get sound_player_next => 'Next file';

  @override
  String get sound_player_pause => 'Pause';

  @override
  String get sound_player_random =>
      'Play like in the game: a file picked by its weight';

  @override
  String get sound_player_close => 'Close the player';

  @override
  String get sound_player_apply => 'Apply';

  @override
  String get sound_player_apply_tooltip =>
      'Save this volume and pitch to the file';

  @override
  String get sound_player_reset => 'Reset';

  @override
  String get sound_player_reset_tooltip =>
      'Back to the volume and pitch of the file';

  @override
  String get sound_player_tune => 'Try out volume and pitch';

  @override
  String get sound_asset_choose => 'Choose uploaded sound';

  @override
  String get sound_file_plays_event => 'Plays another sound event';

  @override
  String get sound_asset_none => 'No uploaded sound, e.g. a vanilla one';

  @override
  String get sound_asset_unlink => 'Unlink the uploaded sound';

  @override
  String get sound_files_drop => 'Drop .ogg files to add them to this event';

  @override
  String get sound_picker_title => 'Add sounds';

  @override
  String get sound_picker_drop => 'Drop .ogg files to upload them';

  @override
  String get sound_picker_upload =>
      'Drop .ogg files anywhere here to add them, or';

  @override
  String sound_picker_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files skipped, only .ogg is supported',
      one: 'One file skipped, only .ogg is supported',
    );
    return '$_temp0';
  }

  @override
  String get sound_drop_rejected => 'Only .ogg files';

  @override
  String get sound_picker_sort => 'Sort';

  @override
  String get sound_picker_manual =>
      'Add manually, e.g. a vanilla sound or another event';

  @override
  String get sound_picker_manual_label => 'Vanilla sound or event';

  @override
  String sound_picker_add(int count) {
    return 'Add $count';
  }

  @override
  String get sound_picker_in_event => 'In this event';

  @override
  String get sound_picker_empty => 'This project has no sounds yet.';

  @override
  String sound_picker_link_failed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sounds could not be added',
      one: 'One sound could not be added',
    );
    return '$_temp0';
  }

  @override
  String get asset_upload_waiting => 'Waiting';

  @override
  String get asset_upload_uploading => 'Uploading';

  @override
  String asset_upload_key_taken(String key) {
    return 'Every key from $key on is taken';
  }

  @override
  String get asset_upload_failed => 'The upload failed';

  @override
  String get asset_upload_dismiss => 'Dismiss';

  @override
  String sound_file_card_subtitle(
    String type,
    String volume,
    String pitch,
    int weight,
  ) {
    return '$type · Volume $volume · Pitch $pitch · Weight $weight';
  }

  @override
  String get font_char_label => 'Code points *';

  @override
  String get font_char_helper =>
      'Hex code points separated by spaces, e.g. E000 E001';

  @override
  String get font_char_info_title => 'Font characters';

  @override
  String get font_char_info_intro =>
      'A font maps the cells of its texture to characters. Stelaris only allows characters of the Unicode Private Use Area for this. Unicode leaves these characters without meaning, so a custom glyph never replaces a letter, digit or emoji that players type or see in chat.';

  @override
  String get font_char_info_areas_title => 'Private Use Areas';

  @override
  String get font_char_info_areas =>
      'There are three areas: E000–F8FF with 6,400 characters, and the planes 15 (F0000–FFFFD) and 16 (100000–10FFFD) with about 65,000 characters each. Minecraft supports all three.';

  @override
  String get font_char_info_input_title => 'Input';

  @override
  String get font_char_info_input =>
      'The characters have no visible shape outside the game, so you type and see them as hex code points, separated by spaces: E000 E001 E002. A code point has 4 to 6 hex digits.';

  @override
  String get font_char_info_rows_title => 'One line per row';

  @override
  String get font_char_info_rows =>
      'Each line stands for one row of the texture grid, from left to right, and the lines go from top to bottom. Minecraft cuts the texture into cells by the number of lines and their length, so all lines must have the same length. A texture with 3×2 icons needs 2 lines of 3 code points, a strip of 6 icons on top of each other needs 6 lines of 1 code point.';

  @override
  String font_char_length(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count code points',
      one: '1 code point',
    );
    return '$_temp0';
  }

  @override
  String font_char_length_deviates(int count, int expected) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count code points',
      one: '1 code point',
    );
    return '$_temp0, the other lines have $expected';
  }

  @override
  String font_char_rows_differ(String lengths) {
    return 'The lines have different lengths ($lengths code points). Minecraft rejects a font whose lines differ in length, give them all the same number of code points.';
  }

  @override
  String get tab_components => 'Components';

  @override
  String get component_add_title => 'Add component';

  @override
  String get component_search_hint => 'Search components or categories';

  @override
  String component_search_in(String category) {
    return 'Search in $category';
  }

  @override
  String get component_filter_tooltip => 'Filter by category';

  @override
  String get component_search_empty => 'No component matches the search.';

  @override
  String component_category_only(String category) {
    return 'Only show $category';
  }

  @override
  String get component_all_categories => 'All categories';

  @override
  String get component_default_label => 'Default';

  @override
  String get component_default_tooltip =>
      'The material has this component by default';

  @override
  String component_overrides_default(String category) {
    return '$category · overrides the default';
  }

  @override
  String enchantment_page_title(int count) {
    return 'Enchantments ($count)';
  }

  @override
  String component_page_title(int count) {
    return 'Components ($count)';
  }

  @override
  String get component_empty_header => 'No components yet';

  @override
  String get component_empty_body =>
      'Add a component to change how the item behaves, e.g. food or a tool.';

  @override
  String get component_delete_tooltip => 'Delete component';

  @override
  String get component_delete_title => 'Delete component';

  @override
  String component_delete_header(String name) {
    return 'Delete $name from the item?';
  }

  @override
  String get component_unknown => 'Unknown component';

  @override
  String component_not_in_catalog(String key) {
    return '$key is not in the component catalog';
  }

  @override
  String get component_summary_set => 'Set';

  @override
  String component_summary_entries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String get component_not_editable => 'Not editable yet';

  @override
  String component_not_editable_type(String type) {
    return 'not editable yet ($type).';
  }

  @override
  String get component_no_value =>
      'This component has no value. Adding it to the item is enough.';

  @override
  String get component_field_enabled => 'Enabled';

  @override
  String get component_field_color => 'Color';

  @override
  String get component_field_entries => 'Entries';

  @override
  String get component_field_more => 'More fields';

  @override
  String component_field_remove(String label) {
    return 'Remove $label';
  }

  @override
  String component_key_helper(String registry) {
    return 'Key from the $registry registry';
  }

  @override
  String get component_key_required => 'A key is required';

  @override
  String get component_key_invalid => 'Expected a key like minecraft:stone';

  @override
  String get component_tag_mode_keys => 'Keys';

  @override
  String get component_tag_mode_tag => 'Tag';

  @override
  String component_tag_helper(String registry) {
    return 'Tag from the $registry registry';
  }

  @override
  String get component_tag_required => 'A tag is required';

  @override
  String get component_tag_invalid => 'Expected a tag like #minecraft:logs';

  @override
  String get component_value_required => 'A value is required';

  @override
  String get component_not_a_number => 'Not a number';

  @override
  String component_range_min(String min) {
    return 'At least $min';
  }

  @override
  String component_range_max(String max) {
    return 'At most $max';
  }

  @override
  String component_range_between(String min, String max) {
    return 'Between $min and $max';
  }

  @override
  String get component_color_invalid => 'Expected #RRGGBB';

  @override
  String get component_entry_add => 'Add entry';

  @override
  String get component_entry_remove => 'Remove entry';

  @override
  String get component_entries_empty => 'No entries';

  @override
  String get minimessage_bold => 'Bold';

  @override
  String get minimessage_italic => 'Italic';

  @override
  String get minimessage_underline => 'Underline';

  @override
  String get minimessage_strikethrough => 'Strikethrough';

  @override
  String get minimessage_color => 'Color';

  @override
  String get minimessage_gradient => 'Gradient';

  @override
  String minimessage_gradient_pick(int index, int count) {
    return 'Pick color $index of $count';
  }

  @override
  String minimessage_gradient_colors(int count) {
    return '$count colors';
  }

  @override
  String get minimessage_hex_hint => '#ff00aa';

  @override
  String get minimessage_hex_apply => 'Use this color';

  @override
  String get minimessage_hex_invalid => 'A hex color like #ff00aa';

  @override
  String get minimessage_preview => 'Preview';

  @override
  String get minimessage_rainbow => 'Rainbow';

  @override
  String get minimessage_clear => 'Clear formatting';

  @override
  String get minimessage_guide_title => 'MiniMessage tags';

  @override
  String get minimessage_guide_color =>
      'A named color like red or gold, or a hex color like #ff00aa.';

  @override
  String get minimessage_guide_decoration =>
      'Bold, italic, underlined and strikethrough. Close with </b>, or turn off inside a block with <!b>.';

  @override
  String get minimessage_guide_gradient =>
      'A gradient over two or more colors.';

  @override
  String get minimessage_guide_rainbow =>
      'The colors of the rainbow over the text.';

  @override
  String get minimessage_guide_reset =>
      'Ends all colors and formatting at once.';

  @override
  String get book_title => 'Title';

  @override
  String get book_author => 'Author';

  @override
  String get book_generation => 'Generation';

  @override
  String get book_generation_original => 'Original';

  @override
  String get book_generation_copy => 'Copy of original';

  @override
  String get book_generation_copy_of_copy => 'Copy of a copy';

  @override
  String get book_generation_tattered => 'Tattered';

  @override
  String book_page_of(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get book_page_previous => 'Previous page';

  @override
  String get book_page_next => 'Next page';

  @override
  String get book_page_add => 'Add a page after this one';

  @override
  String get book_page_remove => 'Remove this page';

  @override
  String get book_pages_empty => 'The book has no pages yet.';

  @override
  String get book_page_first => 'Add the first page';

  @override
  String get book_preview => 'How the page looks';

  @override
  String get book_advanced => 'Advanced';

  @override
  String get book_filtered_title => 'Title for the chat filter';

  @override
  String get book_filtered_page => 'Page for the chat filter';

  @override
  String get book_filtered_hint =>
      'Shown instead to players with the chat filter on. Empty uses the normal one.';

  @override
  String get book_resolved => 'Resolved';

  @override
  String get book_resolved_hint =>
      'The text is final, the game doesn\'t fill in selectors or scores when the book is opened.';

  @override
  String get edit_card_placeholder => 'Not set';

  @override
  String edit_card_edit(String label) {
    return 'Edit $label';
  }

  @override
  String get font_section_source => 'Source';

  @override
  String get font_section_metrics => 'Metrics';

  @override
  String get font_hint_provider => 'The provider type, e.g. bitmap';

  @override
  String get font_hint_texture =>
      'A texture of the project, chosen or uploaded';

  @override
  String get font_texture_loading => 'Loading…';

  @override
  String get font_texture_missing => 'The texture could not be loaded';

  @override
  String get texture_preview_failed => 'The texture could not be shown';

  @override
  String get font_hint_ascent =>
      'Pixels above the baseline, at most the height';

  @override
  String get font_hint_height => 'Height of a glyph in pixels, 8 by default';

  @override
  String get sound_section_general => 'Event';

  @override
  String get sound_hint_key =>
      'A sound key, e.g. entity.player.hurt or custom:ui/click';

  @override
  String get sound_hint_subtitle =>
      'Shown to players with subtitles on, e.g. Player hurts';

  @override
  String get sound_source => 'Source';

  @override
  String get sound_hint_source =>
      'The volume slider in the sound options that controls it';

  @override
  String get sound_minimum_value => 'Minimum value';

  @override
  String get sound_hint_minimum_value =>
      'The lowest value the sound event accepts, from 0 to 1';

  @override
  String get advancement_section_display => 'Display';

  @override
  String get advancement_section_text => 'Text';

  @override
  String get advancement_section_position => 'Position';

  @override
  String get advancement_hint_material =>
      'The icon, a material like minecraft:diamond';

  @override
  String get advancement_hint_frame =>
      'Task and goal show a green description, challenge a purple one';

  @override
  String get attribute_section_values => 'Values';

  @override
  String get attribute_section_client => 'Client';

  @override
  String get attribute_hint_minimum =>
      'The lowest value, at most the default value';

  @override
  String get attribute_hint_default =>
      'The base value, between the minimum and the maximum';

  @override
  String get attribute_hint_maximum =>
      'The highest value, greater than 0 and at least the default value';

  @override
  String get attribute_hint_translation_key =>
      'Translates the name, e.g. attribute.name.max_health';

  @override
  String validation_attribute_minimum_above_default(String value) {
    return 'At most the default value ($value)';
  }

  @override
  String validation_attribute_default_below_minimum(String value) {
    return 'At least the minimum value ($value)';
  }

  @override
  String validation_attribute_default_above_maximum(String value) {
    return 'At most the maximum value ($value)';
  }

  @override
  String validation_attribute_maximum_below_default(String value) {
    return 'At least the default value ($value)';
  }

  @override
  String get asset_preview_reset_view => 'Reset view';

  @override
  String get asset_preview_auto_rotate => 'Auto-rotate';

  @override
  String get asset_preview_reduced_detail => 'Reduced detail';

  @override
  String asset_preview_unsupported(String parts) {
    return 'Not shown: $parts';
  }

  @override
  String get asset_preview_unavailable =>
      'The 3D preview is not available on this platform.';

  @override
  String get asset_preview_failed => 'The model could not be shown.';

  @override
  String get item_model_preview_title => 'Preview';

  @override
  String get asset_picker_key => 'Key';

  @override
  String get asset_picker_kind_model => 'Model';

  @override
  String get asset_picker_kind_bbmodel => 'Blockbench model';

  @override
  String get asset_library_kind_texture => 'Texture';

  @override
  String get asset_library_kind_sound => 'Sound';

  @override
  String asset_upload_drop(String browse) {
    return 'Drag a file here or $browse';
  }

  @override
  String get asset_upload_browse => 'browse';

  @override
  String get asset_upload_drop_now => 'Drop to add the file';

  @override
  String get asset_upload_formats =>
      'PNG textures, model JSON or Blockbench models (.bbmodel)';

  @override
  String get asset_upload_change => 'Choose another file';

  @override
  String get asset_upload_remove => 'Remove the file';

  @override
  String get asset_upload_now => 'Now';

  @override
  String get asset_upload_new => 'New';

  @override
  String asset_upload_file_details(String kind, String size) {
    return '$kind · $size';
  }

  @override
  String get asset_upload_unsupported_file =>
      'Only .png, .json and .bbmodel files can be uploaded.';

  @override
  String get asset_upload_formats_models =>
      'Model JSON or Blockbench models (.bbmodel)';

  @override
  String get asset_upload_formats_texture => 'PNG textures';

  @override
  String get asset_upload_unsupported_models =>
      'Only .json and .bbmodel files can be uploaded here.';

  @override
  String get asset_upload_unsupported_texture =>
      'Only .png files can be uploaded here.';

  @override
  String get asset_upload_formats_sound => 'Mono Ogg Vorbis sounds (.ogg)';

  @override
  String get asset_upload_unsupported_sound =>
      'Only .ogg files can be uploaded here.';

  @override
  String get asset_upload_read_failed => 'The file could not be read.';

  @override
  String asset_upload_too_large(String name, String size, String max) {
    return '$name has $size, a file may have at most $max.';
  }

  @override
  String asset_upload_progress(int percent) {
    return 'Uploading … $percent%';
  }

  @override
  String get asset_upload_starting => 'Uploading …';

  @override
  String get asset_upload_cancel => 'Cancel upload';

  @override
  String texture_preview_too_large(int width, int height) {
    return 'No preview for a texture of $width × $height pixels';
  }

  @override
  String asset_upload_key_helper(String example) {
    return 'The path in the resource pack, e.g. $example';
  }

  @override
  String get asset_upload_key_empty => 'Enter a key.';

  @override
  String asset_upload_key_no_namespace(String namespace) {
    return 'Start the key with a namespace, e.g. $namespace:';
  }

  @override
  String get asset_upload_key_bad_namespace =>
      'The namespace may only contain a-z, 0-9, _, . and -.';

  @override
  String get asset_upload_key_bad_path =>
      'The path may only contain a-z, 0-9, _, ., - and /.';

  @override
  String get asset_upload_name => 'Name';

  @override
  String get asset_upload_name_helper => 'How the asset is shown in Stelaris';

  @override
  String get asset_upload_name_empty => 'Enter a name.';

  @override
  String get asset_picker_title => 'Choose a model';

  @override
  String get asset_picker_title_texture => 'Choose a texture';

  @override
  String get asset_picker_title_sound => 'Choose a sound';

  @override
  String get asset_pick_model_tooltip => 'Choose a model from the project';

  @override
  String get asset_picker_choose => 'Choose';

  @override
  String get asset_picker_empty => 'This project has no models yet.';

  @override
  String get asset_picker_empty_texture => 'This project has no textures yet.';

  @override
  String get asset_picker_empty_sound => 'This project has no sounds yet.';

  @override
  String get asset_picker_load_failed => 'The models could not be loaded.';

  @override
  String get asset_picker_load_failed_texture =>
      'The textures could not be loaded.';

  @override
  String get asset_picker_load_failed_sound =>
      'The sounds could not be loaded.';

  @override
  String get asset_picker_retry => 'Try again';

  @override
  String get asset_picker_upload_action => 'Upload';

  @override
  String get asset_picker_replace => 'Upload new version';

  @override
  String asset_picker_replaced(String name) {
    return 'Stored a new version of $name.';
  }

  @override
  String get asset_picker_tab_existing => 'Choose existing';

  @override
  String get asset_picker_tab_upload => 'Upload new';

  @override
  String get asset_picker_search => 'Search by name or key';

  @override
  String get asset_picker_search_clear => 'Clear the search';

  @override
  String get asset_picker_no_match => 'Nothing matches the search.';

  @override
  String get asset_picker_back => 'Back to the list';

  @override
  String get asset_picker_back_out => 'Back';

  @override
  String asset_upload_replace_title(String name) {
    return 'New version of $name';
  }

  @override
  String asset_upload_replace_hint(String key) {
    return 'The file replaces the one stored under $key, wherever it is used.';
  }

  @override
  String asset_upload_replace_conflict(String name) {
    return '$name was changed meanwhile. Go back to see the stored version.';
  }

  @override
  String asset_picker_texture_uploaded(String key) {
    return 'Uploaded the texture $key. Only models can be chosen for an item.';
  }

  @override
  String get asset_models_title => 'Models';

  @override
  String get asset_models_no_project => 'Choose a project to see its models.';

  @override
  String get asset_models_no_matches => 'No model matches the search.';

  @override
  String get asset_textures_title => 'Textures';

  @override
  String get asset_textures_no_project =>
      'Choose a project to see its textures.';

  @override
  String get asset_textures_empty =>
      'This project has no textures yet. Upload one to get started.';

  @override
  String asset_textures_count_filtered(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String get asset_textures_no_matches => 'No texture matches the search.';

  @override
  String get asset_textures_none_unused => 'Every texture is in use.';

  @override
  String get asset_textures_load_failed => 'The textures could not be loaded.';

  @override
  String get asset_textures_upload_title => 'Upload a texture';

  @override
  String get asset_picker_choose_files => 'choose files';

  @override
  String asset_picker_already_stored(String file, String name) {
    return '$file is already in the project as $name';
  }

  @override
  String asset_picker_already_stored_many(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files were already in the project',
      one: 'One file was already in the project',
    );
    return '$_temp0';
  }

  @override
  String asset_textures_picker_drop_hint(String key) {
    return 'Drop .png files anywhere here to store them under $key, or';
  }

  @override
  String asset_textures_picker_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files skipped, only .png is supported',
      one: 'One file skipped, only .png is supported',
    );
    return '$_temp0';
  }

  @override
  String get asset_textures_picker_drop => 'Drop .png files to upload them';

  @override
  String get asset_textures_drop_rejected => 'Only .png files';

  @override
  String get asset_textures_picker_filter => 'Filter & sort';

  @override
  String get asset_textures_picker_sort_key => 'Key (A–Z)';

  @override
  String get asset_textures_picker_sort_edited => 'Edited (newest first)';

  @override
  String get asset_textures_picker_update => 'Update…';

  @override
  String get asset_textures_picker_preview_show => 'Show preview';

  @override
  String get asset_textures_picker_preview_hide => 'Hide preview';

  @override
  String asset_textures_picker_also_used(String uses) {
    return 'Also used in $uses. They show the new version too.';
  }

  @override
  String get asset_textures_used_in => 'Used in';

  @override
  String get asset_textures_unused_filter => 'Unused';

  @override
  String get asset_textures_unused => 'Not used anywhere yet.';

  @override
  String get asset_textures_usages_failed =>
      'Where the texture is used could not be loaded.';

  @override
  String get asset_textures_usages_failed_short => 'Uses could not be loaded';

  @override
  String get asset_textures_usages_retry => 'Try again';

  @override
  String asset_textures_usage_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used $count times',
      one: 'Used once',
      zero: 'Not used',
    );
    return '$_temp0';
  }

  @override
  String get asset_textures_used_resource_icon => 'Resource pack icon';

  @override
  String get asset_textures_used_data_icon => 'Data pack icon';

  @override
  String asset_textures_same_key(String name) {
    return '$name has the same key, so models use that texture instead of this one.';
  }

  @override
  String get asset_textures_delete => 'Delete';

  @override
  String asset_textures_delete_title(String name) {
    return 'Delete $name?';
  }

  @override
  String get asset_textures_delete_warning =>
      'Fonts and pack icons using it lose this texture, and models referring to its key miss it. This can\'t be undone.';

  @override
  String asset_textures_extracted_from(String model) {
    return 'From $model';
  }

  @override
  String get asset_models_empty =>
      'This project has no models yet. Upload one to get started.';

  @override
  String get asset_models_load_failed => 'The models could not be loaded.';

  @override
  String get asset_models_upload_title => 'Upload a model';

  @override
  String asset_models_missing_tooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textures of this model are missing',
      one: '1 texture of this model is missing',
    );
    return '$_temp0';
  }

  @override
  String get asset_model_info => 'General';

  @override
  String get asset_model_kind => 'Kind';

  @override
  String get asset_model_file => 'File';

  @override
  String get asset_model_size => 'Size';

  @override
  String get asset_model_changed => 'Last change';

  @override
  String get asset_model_used_by => 'Used by';

  @override
  String get asset_model_used_by_none => 'No item uses this model yet.';

  @override
  String get asset_model_used_by_failed => 'The items could not be loaded.';

  @override
  String get asset_model_textures => 'Textures';

  @override
  String get asset_model_textures_none => 'This model refers to no textures.';

  @override
  String get asset_model_texture_missing => 'Missing';

  @override
  String get asset_model_texture_embedded => 'Embedded in the Blockbench model';

  @override
  String asset_model_texture_also_in(String models) {
    return 'Also in: $models';
  }

  @override
  String get asset_upload_key_fixed =>
      'The model refers to this key, so the texture is stored under it.';

  @override
  String get asset_model_texture_upload_title => 'Upload the missing texture';

  @override
  String get asset_models_from_texture => 'New from texture';

  @override
  String get asset_models_from_texture_title => 'New model from a texture';

  @override
  String get asset_model_texture_present => 'Texture';

  @override
  String get asset_model_texture_upload_hint => 'Click to upload it';

  @override
  String get asset_model_update => 'Update';

  @override
  String asset_model_updated(String name) {
    return '$name was updated.';
  }

  @override
  String asset_model_update_conflict(String name) {
    return '$name was changed in the meantime. The page now shows the current version, check it and update again.';
  }

  @override
  String get asset_model_revisions => 'Versions';

  @override
  String asset_model_revisions_title(String name) {
    return 'Versions of $name';
  }

  @override
  String get asset_model_revisions_failed =>
      'The versions could not be loaded.';

  @override
  String asset_model_revision(int number) {
    return 'Version $number';
  }

  @override
  String get asset_model_revision_current => 'Current';

  @override
  String get asset_model_revision_download => 'Download this version';

  @override
  String get asset_model_revision_restore => 'Restore this version';

  @override
  String asset_model_revision_restore_title(int number) {
    return 'Restore version $number?';
  }

  @override
  String asset_model_revision_restore_body(int number, String name) {
    return 'The file of version $number becomes the current file of $name. This adds a new version, so the current file stays in the list.';
  }

  @override
  String get asset_model_revision_restore_action => 'Restore';

  @override
  String asset_model_revision_restored(int number, String name) {
    return 'Version $number of $name was restored.';
  }

  @override
  String asset_model_revision_conflict(String name) {
    return '$name was changed in the meantime. The page now shows the current version, check it and restore again.';
  }

  @override
  String asset_model_missing_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textures of this model are missing.',
      one: '1 texture of this model is missing.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'them',
      one: 'it',
    );
    return '$_temp0 Upload $_temp1 from the textures below.';
  }

  @override
  String get navigation_group_assets => 'Assets';

  @override
  String get navigation_group_runtime => 'Runtime';

  @override
  String get navigation_group_build => 'Build';

  @override
  String get navigation_attributes => 'Attributes';

  @override
  String get navigation_items => 'Items';

  @override
  String get navigation_advancements => 'Advancements';

  @override
  String get navigation_fonts => 'Fonts';

  @override
  String get navigation_sound => 'Sound';

  @override
  String get navigation_blockstates => 'Blockstates';

  @override
  String get navigation_expressions => 'Expressions';

  @override
  String get navigation_functions => 'Functions';

  @override
  String get navigation_models => 'Models';

  @override
  String get navigation_textures => 'Textures';

  @override
  String get navigation_generator => 'Generator';

  @override
  String get expression_preview_title => 'Preview';

  @override
  String get expression_preview_copy => 'Copy the full value';

  @override
  String get expression_preview_reset_values =>
      'Reset to the stored test values';

  @override
  String get expression_preview_value_not_saved =>
      'Only for the preview, not saved';

  @override
  String get expression_preview_no_project =>
      'Select a project to see the result.';

  @override
  String expression_preview_missing_values(String names) {
    return 'Give a test value to $names to see the result.';
  }

  @override
  String get generator_demo_banner =>
      'Demo data: the releases, publishes and downloads on this page are simulated, not real.';

  @override
  String get generator_branch_label => 'vulpes-base branch';

  @override
  String get generator_branches_loading => 'Loading the vulpes-base branches…';

  @override
  String get generator_branches_failed =>
      'The vulpes-base branches could not be loaded.';

  @override
  String get generator_branches_empty => 'No vulpes-base branch is available.';

  @override
  String get generator_retry => 'Retry';

  @override
  String get generator_tab_local => 'Test locally';

  @override
  String get generator_tab_publish => 'Publish';

  @override
  String get generator_tab_versions => 'Published versions';

  @override
  String get generator_no_project => 'Select a project to use the generator.';

  @override
  String get generator_local_description =>
      'Download the generated code of this project on the selected vulpes-base branch and try it before publishing.';

  @override
  String generator_local_download(String filename) {
    return 'Download $filename';
  }

  @override
  String generator_local_saved(String filename) {
    return 'Saved $filename.';
  }

  @override
  String get generator_download_failed =>
      'The local build could not be downloaded.';

  @override
  String get generator_publish_description =>
      'Publish the generated code as a new version, compiled against the selected vulpes-base branch.';

  @override
  String get generator_channel_release => 'Release';

  @override
  String get generator_channel_snapshot => 'Snapshot';

  @override
  String get generator_bump_current => 'Current';

  @override
  String get generator_bump_major => 'Major';

  @override
  String get generator_bump_minor => 'Minor';

  @override
  String get generator_bump_patch => 'Patch';

  @override
  String get generator_bump_custom => 'Custom';

  @override
  String get generator_custom_label => 'Version';

  @override
  String get generator_custom_hint => 'X.Y.Z';

  @override
  String get generator_custom_malformed =>
      'Enter the version as X.Y.Z, for example 1.2.3.';

  @override
  String generator_custom_published(String version) {
    return '$version is already published. A release cannot be published twice.';
  }

  @override
  String get generator_publish_custom_button => 'Publish';

  @override
  String generator_publish_button(String version) {
    return 'Publish $version';
  }

  @override
  String get generator_publish_versions_loading =>
      'Loading the published versions to propose the next one…';

  @override
  String get generator_publish_versions_failed =>
      'The next version is proposed from the published versions, which could not be loaded.';

  @override
  String generator_publish_unreadable(String version) {
    return 'The published version \"$version\" cannot be read, so no next version can be proposed. Publishing is disabled.';
  }

  @override
  String generator_confirm_title(String version) {
    return 'Publish $version?';
  }

  @override
  String generator_confirm_body(String version, String channel, String branch) {
    return 'This publishes $version as a $channel, compiled against the vulpes-base branch $branch.';
  }

  @override
  String generator_confirm_replace(String version) {
    return '$version is already published. Publishing replaces the existing $version.';
  }

  @override
  String generator_publish_success(String version) {
    return 'Published $version';
  }

  @override
  String get generator_result_coordinates => 'Coordinates';

  @override
  String get generator_result_revision => 'Revision';

  @override
  String get generator_result_base => 'vulpes-base commit';

  @override
  String get generator_result_gradle => 'Gradle dependency';

  @override
  String get generator_copy => 'Copy';

  @override
  String get generator_copy_commit => 'Copy the full commit';

  @override
  String get generator_copied => 'Copied to the clipboard.';

  @override
  String generator_publish_conflict(String version) {
    return '$version is already published. The published versions have been reloaded, so the proposal moves on to the next free version.';
  }

  @override
  String get generator_publish_rejected =>
      'The generated code does not compile against the selected vulpes-base branch. Nothing was published.';

  @override
  String get generator_publish_truncated =>
      'Only the first 100 errors are shown.';

  @override
  String get generator_publish_failed => 'The version could not be published.';

  @override
  String generator_error_status(String status) {
    return 'Status $status';
  }

  @override
  String get generator_error_network => 'The generator could not be reached.';

  @override
  String get generator_error_unavailable =>
      'The generator could not reach a service it needs: the backend, vulpes-base or the Maven repository.';

  @override
  String get generator_versions_description =>
      'The releases and snapshots this project has published, newest first.';

  @override
  String get generator_versions_empty =>
      'This project has not published a version yet.';

  @override
  String get generator_versions_unavailable =>
      'The Maven repository cannot be read right now.';

  @override
  String get generator_versions_failed =>
      'The published versions could not be loaded.';

  @override
  String generator_versions_download(String version) {
    return 'Download $version as a local build';
  }

  @override
  String get generator_versions_copy => 'Copy the Gradle line';

  @override
  String get generator_local_title => 'Local build';

  @override
  String get generator_publish_title => 'Next version';

  @override
  String generator_publish_latest(String version) {
    return 'Latest release: $version';
  }

  @override
  String get generator_publish_first =>
      'No release yet, so this is the first one.';

  @override
  String generator_publish_republish(String version) {
    return 'Publishes $version again and replaces it.';
  }

  @override
  String get generator_publish_no_snapshot =>
      'No snapshot is published yet, so there is nothing to republish.';

  @override
  String get generator_publish_outcome_title => 'Last publish';

  @override
  String get generator_versions_title => 'Published versions';

  @override
  String get generator_versions_empty_hint =>
      'Publish a release or snapshot on the Publish tab.';

  @override
  String get generator_no_project_hint =>
      'The generator works on the project selected in the top bar.';

  @override
  String get generator_local_howto_title => 'How to use it';

  @override
  String get generator_local_step_download =>
      'Download the zip for the selected vulpes-base branch.';

  @override
  String generator_local_step_unzip(String project) {
    return 'Unzip it into the project root. It creates vulpes/$project/.';
  }

  @override
  String generator_local_step_build(String project) {
    return 'Build as usual. The Gradle plugin uses vulpes/$project/ in place of the published version.';
  }

  @override
  String generator_local_step_remove(String project) {
    return 'Delete vulpes/$project/ to build against the published version again.';
  }

  @override
  String get generator_current_title => 'Currently published';

  @override
  String get generator_current_none => 'Nothing published on this channel yet.';

  @override
  String get generator_channel_label => 'Channel';

  @override
  String get generator_bump_label => 'Raise';

  @override
  String get generator_info_title => 'About the generator';

  @override
  String get generator_info_intro =>
      'The generator packages the selected project for the Vulpes Gradle plugin. Every build is first compiled against a vulpes-base branch, so code that does not compile is never handed out.';

  @override
  String get generator_info_local =>
      'Downloads the current state of the project as a zip. Unzip it into your project root to try it with Gradle before anything is published.';

  @override
  String get generator_info_publish =>
      'Publishes the next version to the Maven repository. A release (X.Y.Z) is final and cannot be published twice. A snapshot (X.Y.Z-SNAPSHOT) can be published again and replaces the previous one.';

  @override
  String get generator_info_versions =>
      'Lists every release and snapshot of the project. Each one can be downloaded as a local build, or its Gradle line copied into a build script.';

  @override
  String get generator_info_demo =>
      'Demo mode is on: nothing on this page reaches the generator. Set \"generatorDemo\": false in config.json to use the real one.';

  @override
  String get blockstate_picker_title => 'Choose a block';

  @override
  String get blockstate_picker_search => 'Search blocks';

  @override
  String blockstate_picker_search_in(String group) {
    return 'Search in $group';
  }

  @override
  String get blockstate_picker_all => 'All blocks';

  @override
  String get blockstate_picker_filter => 'Filter by block type';

  @override
  String get blockstate_picker_no_match => 'No block matches the search.';

  @override
  String blockstate_picker_only_group(String group) {
    return 'Show only $group';
  }

  @override
  String blockstate_states(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count states',
      one: '1 state',
    );
    return '$_temp0';
  }

  @override
  String blockstate_contexts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contexts',
      one: '1 context',
    );
    return '$_temp0';
  }

  @override
  String get blockstate_group_stairs => 'Stairs';

  @override
  String get blockstate_group_slab => 'Slabs';

  @override
  String get blockstate_group_fence => 'Fences';

  @override
  String get blockstate_group_fence_gate => 'Fence gates';

  @override
  String get blockstate_group_wall => 'Walls';

  @override
  String get blockstate_group_door => 'Doors';

  @override
  String get blockstate_group_trapdoor => 'Trapdoors';

  @override
  String get blockstate_group_button => 'Buttons';

  @override
  String get blockstate_group_pressure_plate => 'Pressure plates';

  @override
  String get blockstate_group_sign => 'Signs';

  @override
  String get blockstate_group_pane => 'Panes and bars';

  @override
  String get blockstate_group_bed => 'Beds';

  @override
  String get blockstate_group_candle => 'Candles';

  @override
  String get blockstate_group_banner => 'Banners';

  @override
  String get blockstate_group_head => 'Heads';

  @override
  String get blockstate_group_rail => 'Rails';

  @override
  String get blockstate_group_leaves => 'Leaves';

  @override
  String get blockstate_group_pillar => 'Logs and pillars';

  @override
  String get blockstate_group_other => 'Other';

  @override
  String get blockstate_group_none => 'Without properties';

  @override
  String blockstate_list_title(int count) {
    return 'Blockstates ($count)';
  }

  @override
  String get blockstate_empty => 'No blockstates yet.';

  @override
  String get blockstate_delete_title => 'Delete blockstate';

  @override
  String get blockstate_delete_warning =>
      'Its rules are removed from the file of the block, the other contexts stay.';

  @override
  String get blockstate_create_title => 'Create blockstate';

  @override
  String get blockstate_create_name => 'Name';

  @override
  String get blockstate_create_fixed =>
      'Name and block cannot be changed afterwards.';

  @override
  String blockstate_create_shared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The block already has $count contexts, they share its file.',
      one: 'The block already has 1 context, they share its file.',
    );
    return '$_temp0 Name and block cannot be changed afterwards.';
  }

  @override
  String blockstate_rules_title(int count) {
    return 'Rules ($count)';
  }

  @override
  String get blockstate_rule_add => 'Add rule';

  @override
  String blockstate_rule(int number) {
    return 'Rule $number';
  }

  @override
  String blockstate_rule_overlap(String rule, int count, String names) {
    return '$rule · $count also in $names';
  }

  @override
  String get blockstate_rule_any_state => 'Every state';

  @override
  String get blockstate_rule_delete_title => 'Delete rule';

  @override
  String blockstate_rule_delete_header(String rule) {
    return '$rule will be removed.';
  }

  @override
  String get blockstate_rule_split_facing => 'Split per facing and rotate';

  @override
  String get blockstate_rule_when => 'When';

  @override
  String get blockstate_rule_then => 'Then';

  @override
  String get blockstate_rule_no_properties => 'The block has no properties.';

  @override
  String get blockstate_rule_model => 'Model';

  @override
  String get blockstate_rule_rename => 'Rename';

  @override
  String get blockstate_rule_tilt => 'Tilt (x)';

  @override
  String get blockstate_rule_turn => 'Turn (y)';

  @override
  String get blockstate_rule_uvlock => 'Texture lock';

  @override
  String get blockstate_rule_uvlock_hint =>
      'uvlock: the texture stays in place instead of rotating with the model';
}
