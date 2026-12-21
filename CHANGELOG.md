# Changelog

## [1.14.2](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.14.1...v1.14.2) (2026-12-21)


### Bug Fixes

* **list:** stop paged lists from skipping or repeating items after changes ([#416](https://github.com/OneLiteFeatherNET/stelaris/issues/416)) ([b2cd9f6](https://github.com/OneLiteFeatherNET/stelaris/commit/b2cd9f61b4c30ba3f97eee853a497a36dcff99c5))


### Performance Improvements

* stop lists and the blockstate dialog from rebuilding on every dispatch ([#418](https://github.com/OneLiteFeatherNET/stelaris/issues/418)) ([8af17c6](https://github.com/OneLiteFeatherNET/stelaris/commit/8af17c6542f406a9e37098b6aa660f7599e8aa1e))

## [1.14.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.14.0...v1.14.1) (2026-12-21)


### Bug Fixes

* **base:** avoid loops when loading the next page of a list fails ([#412](https://github.com/OneLiteFeatherNET/stelaris/issues/412)) ([3fca649](https://github.com/OneLiteFeatherNET/stelaris/commit/3fca64983cd41ec06dded38fbaf0b0a81840758c))
* **item:** load the enchantments and lore tabs page by page correctly ([#414](https://github.com/OneLiteFeatherNET/stelaris/issues/414)) ([f9655ae](https://github.com/OneLiteFeatherNET/stelaris/commit/f9655ae40850ed904e89b161dff6f8e85c2992ca))


### Performance Improvements

* **asset:** load the asset lists in fewer and parallel requests ([#415](https://github.com/OneLiteFeatherNET/stelaris/issues/415)) ([96dbe1e](https://github.com/OneLiteFeatherNET/stelaris/commit/96dbe1e8aa11f5f87e6a4a95d090dddea66f22d9))

## [1.14.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.13.1...v1.14.0) (2026-12-15)


### Features

* **api:** add get by id to the client api ([#388](https://github.com/OneLiteFeatherNET/stelaris/issues/388)) ([9d344e8](https://github.com/OneLiteFeatherNET/stelaris/commit/9d344e8cae4507fcb34499f49dbc1262e12e8390))
* **gates:** say what a link opens while it loads ([#401](https://github.com/OneLiteFeatherNET/stelaris/issues/401)) ([020e80d](https://github.com/OneLiteFeatherNET/stelaris/commit/020e80df958737956ac58e0888425937190995f8))
* **project:** add a gate that selects the project named by the route ([#389](https://github.com/OneLiteFeatherNET/stelaris/issues/389)) ([d8d3215](https://github.com/OneLiteFeatherNET/stelaris/commit/d8d321588deb10c011a195e735d60f26a0427e18))
* **routes:** move the pages below their project ([#395](https://github.com/OneLiteFeatherNET/stelaris/issues/395)) ([f192ef2](https://github.com/OneLiteFeatherNET/stelaris/commit/f192ef202563ff08ac3d20fc50c19293f980da9a))
* **routes:** open a model's detail page by its id ([#399](https://github.com/OneLiteFeatherNET/stelaris/issues/399)) ([499560b](https://github.com/OneLiteFeatherNET/stelaris/commit/499560ba3625c5c8fba09aa9e777486bd8d53b0f))
* **routes:** use path URLs instead of hash URLs ([#396](https://github.com/OneLiteFeatherNET/stelaris/issues/396)) ([d1c0351](https://github.com/OneLiteFeatherNET/stelaris/commit/d1c035153d88d00c0ad2871255e2317b35aee9d6))
* **share:** copy a link to a model ([#403](https://github.com/OneLiteFeatherNET/stelaris/issues/403)) ([5dfcaa4](https://github.com/OneLiteFeatherNET/stelaris/commit/5dfcaa4687d1d9e6d0d6606efc4a6ebfbec61ae1))


### Bug Fixes

* **auth:** keep the query of a link through sign-in ([#405](https://github.com/OneLiteFeatherNET/stelaris/issues/405)) ([95124f7](https://github.com/OneLiteFeatherNET/stelaris/commit/95124f70ce70102da090036de7b918cad0900769))
* **auth:** return only inside the app after signing in ([#400](https://github.com/OneLiteFeatherNET/stelaris/issues/400)) ([2127ac3](https://github.com/OneLiteFeatherNET/stelaris/commit/2127ac3223f19c82d7e41c96a4093ef810ed3ff1))
* **gates:** keep a newer choice when a load ends late ([#406](https://github.com/OneLiteFeatherNET/stelaris/issues/406)) ([490e37b](https://github.com/OneLiteFeatherNET/stelaris/commit/490e37b6ac04342c825b5c25daf592b25ea16877))
* **item:** keep the shown tab in a copied link ([#404](https://github.com/OneLiteFeatherNET/stelaris/issues/404)) ([dab69b9](https://github.com/OneLiteFeatherNET/stelaris/commit/dab69b9db595fcbdfb436f52861beddbfffc920d))
* **project:** ask about unsaved edits on every project switch ([#392](https://github.com/OneLiteFeatherNET/stelaris/issues/392)) ([f4c7327](https://github.com/OneLiteFeatherNET/stelaris/commit/f4c732765ca94723085a3d9313093e4821e2edde))
* **state:** stop rebuilding pages on unrelated changes ([#402](https://github.com/OneLiteFeatherNET/stelaris/issues/402)) ([cefa106](https://github.com/OneLiteFeatherNET/stelaris/commit/cefa106025754628f2f7d0ece2531123d1deb196))


### Performance Improvements

* **assets:** cache one project at a time ([#409](https://github.com/OneLiteFeatherNET/stelaris/issues/409)) ([de6f348](https://github.com/OneLiteFeatherNET/stelaris/commit/de6f34819adc1a8a289cab16cb1d4bcc9c5cf011))
* **project:** load pack icons from the project ([#411](https://github.com/OneLiteFeatherNET/stelaris/issues/411)) ([109767b](https://github.com/OneLiteFeatherNET/stelaris/commit/109767b98b57b40a9395d5cfd249f521bc6f3f28))
* **upload:** hash files in the browser ([#410](https://github.com/OneLiteFeatherNET/stelaris/issues/410)) ([7fd529c](https://github.com/OneLiteFeatherNET/stelaris/commit/7fd529c974e43e702a52f45af206ea5070c9e453))

## [1.13.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.13.0...v1.13.1) (2026-12-13)


### Bug Fixes

* **attribute:** name the other field when a value crosses its bound ([#381](https://github.com/OneLiteFeatherNET/stelaris/issues/381)) ([d3b2d76](https://github.com/OneLiteFeatherNET/stelaris/commit/d3b2d7647cebeeb3a09c2f01d39b650e9abd4de2))
* **l10n:** take the navigation names and project hints from the localizations ([#386](https://github.com/OneLiteFeatherNET/stelaris/issues/386)) ([a608cf2](https://github.com/OneLiteFeatherNET/stelaris/commit/a608cf289aaf68a7d85f9d41e12f10790562b3c3))
* **settings:** polish the layout of the settings dialog ([#383](https://github.com/OneLiteFeatherNET/stelaris/issues/383)) ([14c4a42](https://github.com/OneLiteFeatherNET/stelaris/commit/14c4a42f32d8d254d2be77a7a0a925ae417f670e))
* **settings:** screen reader font size, footer without heart and percentage spacing ([#384](https://github.com/OneLiteFeatherNET/stelaris/issues/384)) ([2e5b40d](https://github.com/OneLiteFeatherNET/stelaris/commit/2e5b40d194f4b564dd117f68a9830555502e6f0d))
* **snackbar:** take the success, warning and error colors from the theme ([#387](https://github.com/OneLiteFeatherNET/stelaris/issues/387)) ([a53ee9f](https://github.com/OneLiteFeatherNET/stelaris/commit/a53ee9f70fed2b1e4ad4dfbd8263f22f82b73b24))
* **ui:** write the remaining labels in sentence case and keep the card delete icon neutral ([#385](https://github.com/OneLiteFeatherNET/stelaris/issues/385)) ([c1e130d](https://github.com/OneLiteFeatherNET/stelaris/commit/c1e130d27416bf055c4f8ffbcb83a59834fde171))

## [1.13.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.12.0...v1.13.0) (2026-12-04)


### Features

* **asset:** add textures page ([#339](https://github.com/OneLiteFeatherNET/stelaris/issues/339)) ([dcc3a87](https://github.com/OneLiteFeatherNET/stelaris/commit/dcc3a876e4b2ff0036422b95dbff3eda05572ee4))
* **asset:** block same assets from upload ([#368](https://github.com/OneLiteFeatherNET/stelaris/issues/368)) ([2407dc4](https://github.com/OneLiteFeatherNET/stelaris/commit/2407dc4ccba83adbc8c3b457d817167ab608d6fb))
* **asset:** choose and upload in tabs of the asset picker ([#328](https://github.com/OneLiteFeatherNET/stelaris/issues/328)) ([0085cbd](https://github.com/OneLiteFeatherNET/stelaris/commit/0085cbdf59ed84bc260a92a918e9c82187acd17e))
* **asset:** choose font textures from a texture picker ([#341](https://github.com/OneLiteFeatherNET/stelaris/issues/341)) ([bf2ebb6](https://github.com/OneLiteFeatherNET/stelaris/commit/bf2ebb6fe49d07f8831af48668ead4da92043149))
* **asset:** show texture thumbnails in some cases ([#329](https://github.com/OneLiteFeatherNET/stelaris/issues/329)) ([03790bc](https://github.com/OneLiteFeatherNET/stelaris/commit/03790bc311da3d4f2e7db376363188cc8e4786a7))
* **asset:** upload dropped .png files straight in the texture picker and reuse identical ones ([#367](https://github.com/OneLiteFeatherNET/stelaris/issues/367)) ([95c81ea](https://github.com/OneLiteFeatherNET/stelaris/commit/95c81ea4d672f3ddd036eeae2b479293bb29109b))
* **blockstate:** add the rule based blockstate editor ([#332](https://github.com/OneLiteFeatherNET/stelaris/issues/332)) ([696b360](https://github.com/OneLiteFeatherNET/stelaris/commit/696b360b626b45d1af535aeff0a3def8f01370e1))
* **detail:** hide Save on tabs that save on their own ([#363](https://github.com/OneLiteFeatherNET/stelaris/issues/363)) ([6bd3106](https://github.com/OneLiteFeatherNET/stelaris/commit/6bd310684b4b5de268333a75d143a0c17f69af7c))
* **dialog:** fill the key from the name in the create dialog ([#350](https://github.com/OneLiteFeatherNET/stelaris/issues/350)) ([dae0f2e](https://github.com/OneLiteFeatherNET/stelaris/commit/dae0f2e632ad89c58ebd4c9454c02e612c7f35a0))
* **dialog:** rename Save to Apply where nothing is saved yet ([#353](https://github.com/OneLiteFeatherNET/stelaris/issues/353)) ([b8798bf](https://github.com/OneLiteFeatherNET/stelaris/commit/b8798bf038f7077f77f9e52b62f5300cde5d4b6a))
* **navigation:** give blockstates a grass block icon ([#334](https://github.com/OneLiteFeatherNET/stelaris/issues/334)) ([8496881](https://github.com/OneLiteFeatherNET/stelaris/commit/84968818dd281575d8eda5f0180a06f2c1fb9ad2))
* **navigation:** give the generator an anvil icon ([#336](https://github.com/OneLiteFeatherNET/stelaris/issues/336)) ([79b7737](https://github.com/OneLiteFeatherNET/stelaris/commit/79b77375a87b3eacfe0761646afd73876eec96dc))
* **project:** add a refresh button to the project selection ([#356](https://github.com/OneLiteFeatherNET/stelaris/issues/356)) ([7ff26bc](https://github.com/OneLiteFeatherNET/stelaris/commit/7ff26bc320f8175e5bb9c9471bba266839f3cabe))
* **sound:** add a player bar and slim down the sound file cards ([#352](https://github.com/OneLiteFeatherNET/stelaris/issues/352)) ([e3a6977](https://github.com/OneLiteFeatherNET/stelaris/commit/e3a697775fc84513aef29a26b000238a735b25ad))
* **sound:** add sounds from a picker that uploads dropped .ogg files ([#364](https://github.com/OneLiteFeatherNET/stelaris/issues/364)) ([27451f8](https://github.com/OneLiteFeatherNET/stelaris/commit/27451f863ef632e1f703d4b66245e927fa0301f5))
* **sound:** edit the minimum value of a sound event ([77d69ad](https://github.com/OneLiteFeatherNET/stelaris/commit/77d69ada41c2c27f2fc5211d76444ffabef693ad))
* **sound:** pick the source of a sound event ([3883bbf](https://github.com/OneLiteFeatherNET/stelaris/commit/3883bbfbce5e357d182f60e0014d09c7ba98a778))
* **unsaved:** show unsaved edits on the browser tab ([#351](https://github.com/OneLiteFeatherNET/stelaris/issues/351)) ([d6c4e81](https://github.com/OneLiteFeatherNET/stelaris/commit/d6c4e81af038f723b8aed7b42415f5db95b53eae))


### Bug Fixes

* **api:** send requests without a body without a send timeout ([#348](https://github.com/OneLiteFeatherNET/stelaris/issues/348)) ([bf5b342](https://github.com/OneLiteFeatherNET/stelaris/commit/bf5b34220f414ead5292d0e824156561621f11a8))
* **asset:** handle large files on upload ([#330](https://github.com/OneLiteFeatherNET/stelaris/issues/330)) ([64d2cc9](https://github.com/OneLiteFeatherNET/stelaris/commit/64d2cc97d11d6fe8c4ab5119063a72b8c0c8f448))
* **asset:** turn Choose off while the search hides the selected texture ([#372](https://github.com/OneLiteFeatherNET/stelaris/issues/372)) ([a127e09](https://github.com/OneLiteFeatherNET/stelaris/commit/a127e093a4d170973ab49bb80024b93f2d0641e6))
* **auth:** discard the tokens of a sign-out the provider never confirmed ([#325](https://github.com/OneLiteFeatherNET/stelaris/issues/325)) ([bc7b3fb](https://github.com/OneLiteFeatherNET/stelaris/commit/bc7b3fbc84479a839885b86ac44efe0d15807920))
* **blockstate:** keep the hover ink of the block picker rows per row ([55640b3](https://github.com/OneLiteFeatherNET/stelaris/commit/55640b3ab78b14045f628687cd129f3a2cb1270b))
* cleanup deprecated import statement ([d7d3739](https://github.com/OneLiteFeatherNET/stelaris/commit/d7d3739de1ad97147711c757b7e3994e2823329c))
* **deps:** update dependency async_redux to v30 ([#342](https://github.com/OneLiteFeatherNET/stelaris/issues/342)) ([508d726](https://github.com/OneLiteFeatherNET/stelaris/commit/508d726006d6ee67f4a68d1c05d7fd0a5a887aa9))
* **deps:** update dependency crypto to ^3.0.8 ([#369](https://github.com/OneLiteFeatherNET/stelaris/issues/369)) ([7b9bb6e](https://github.com/OneLiteFeatherNET/stelaris/commit/7b9bb6e74d67a1c7184b7555e3501583362fb03d))
* **deps:** update dependency go_router to ^18.1.4 ([#327](https://github.com/OneLiteFeatherNET/stelaris/issues/327)) ([3df7d24](https://github.com/OneLiteFeatherNET/stelaris/commit/3df7d2449cb9a5b14d36ad57cf222310a849d1e7))
* **deps:** update dependency go_router to ^18.1.5 ([#374](https://github.com/OneLiteFeatherNET/stelaris/issues/374)) ([47f8fef](https://github.com/OneLiteFeatherNET/stelaris/commit/47f8fef58f54fbad4c0e323b288bfd53ade0149f))
* **expression:** find functions by their description in the sidebar search ([#373](https://github.com/OneLiteFeatherNET/stelaris/issues/373)) ([0980ab4](https://github.com/OneLiteFeatherNET/stelaris/commit/0980ab4276b95ad0464067d263e7319f07ba68b8))
* **font:** show why the chars or sound files failed to load instead of an empty tab ([#376](https://github.com/OneLiteFeatherNET/stelaris/issues/376)) ([f060acc](https://github.com/OneLiteFeatherNET/stelaris/commit/f060acc444d423d9a8176f38c20319b7b921543f))
* **l10n:** register the material_ui localization delegates ([dc14649](https://github.com/OneLiteFeatherNET/stelaris/commit/dc146494ef5d7849b6be2145d4f75a5b78ab5f63))
* **list:** load only the first page on open and drop it after a project switch ([#357](https://github.com/OneLiteFeatherNET/stelaris/issues/357)) ([b034afd](https://github.com/OneLiteFeatherNET/stelaris/commit/b034afdff01b3b59d5b776978d973dfafdc84122))
* **model:** keep the delete dialog open and say why when a delete fails ([#377](https://github.com/OneLiteFeatherNET/stelaris/issues/377)) ([a1d31e9](https://github.com/OneLiteFeatherNET/stelaris/commit/a1d31e9b38b989cd46ba9914e19e0c6ba72bee00))
* **model:** say in a snack bar why a refresh or the next page failed ([#375](https://github.com/OneLiteFeatherNET/stelaris/issues/375)) ([8c08cd2](https://github.com/OneLiteFeatherNET/stelaris/commit/8c08cd299ad11d3aa6de9f01578147aee02de397))
* **model:** show why a list failed to load instead of an empty page ([#371](https://github.com/OneLiteFeatherNET/stelaris/issues/371)) ([ea8e59f](https://github.com/OneLiteFeatherNET/stelaris/commit/ea8e59f52720817bb5e85a6720caa927f2b4435f))
* **project:** clear the item components and formula check on a project switch ([#361](https://github.com/OneLiteFeatherNET/stelaris/issues/361)) ([3d5550d](https://github.com/OneLiteFeatherNET/stelaris/commit/3d5550d41c73541442a3a48712975ce2674333b5))
* **project:** show a skeleton while projects load and a retry page without a backend ([#355](https://github.com/OneLiteFeatherNET/stelaris/issues/355)) ([1bf5d21](https://github.com/OneLiteFeatherNET/stelaris/commit/1bf5d21932d76dd136f19ebb01ecb5f6f07e7c63))
* **sound:** ask before deleting a sound file in the delete dialog of the other lists ([#365](https://github.com/OneLiteFeatherNET/stelaris/issues/365)) ([40bdcd1](https://github.com/OneLiteFeatherNET/stelaris/commit/40bdcd19bda46cd0aa0fa368668a7a2e87f24439))
* **sound:** play sounds through Web Audio and fade on start, pause, seek and stop ([#359](https://github.com/OneLiteFeatherNET/stelaris/issues/359)) ([6604baa](https://github.com/OneLiteFeatherNET/stelaris/commit/6604baad0f49651a8ccbac9cf41f1a1d41c6b7f1))
* **sound:** space out back, play and next in the player bar ([#358](https://github.com/OneLiteFeatherNET/stelaris/issues/358)) ([9a4a186](https://github.com/OneLiteFeatherNET/stelaris/commit/9a4a18685e5d9c1a7b7f86425a0de1f7e7aa1eac))
* **test:** choose the font texture in a desktop window so the picker grid has room ([#370](https://github.com/OneLiteFeatherNET/stelaris/issues/370)) ([1eca99b](https://github.com/OneLiteFeatherNET/stelaris/commit/1eca99b32a8add93ecbd25c9b25425b3d538d9f4))
* **test:** run the bundled tests on macOS and fail without test files ([#362](https://github.com/OneLiteFeatherNET/stelaris/issues/362)) ([a8eb48b](https://github.com/OneLiteFeatherNET/stelaris/commit/a8eb48bf90a24e15a27578384cc746661df60c1c))
* **ui:** draw icons instead of glyphs that load an extra font ([#354](https://github.com/OneLiteFeatherNET/stelaris/issues/354)) ([5017bcb](https://github.com/OneLiteFeatherNET/stelaris/commit/5017bcb5bf52ffdab74dbc222ba37516d30ee1b1))

## [1.12.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.11.0...v1.12.0) (2026-11-10)


### Features

* **asset:** show the asset picker and its upload as steps of one dialog ([#322](https://github.com/OneLiteFeatherNET/stelaris/issues/322)) ([37ed640](https://github.com/OneLiteFeatherNET/stelaris/commit/37ed640e2d6bf4dc5a229b0b68e7d8b09730310c))
* **font:** enter font chars as code points of the private use area ([#318](https://github.com/OneLiteFeatherNET/stelaris/issues/318)) ([de392fc](https://github.com/OneLiteFeatherNET/stelaris/commit/de392fcaab667995c794784fd6f2910b95ce2585))
* **input:** limit text length ([#316](https://github.com/OneLiteFeatherNET/stelaris/issues/316)) ([3508aeb](https://github.com/OneLiteFeatherNET/stelaris/commit/3508aeb12a035ae4399339a011bdcfaa4779faac))
* **sound:** add upload and play functionality ([#319](https://github.com/OneLiteFeatherNET/stelaris/issues/319)) ([ac64772](https://github.com/OneLiteFeatherNET/stelaris/commit/ac647722b9d45675be162f8c8ce98db98737e195))


### Bug Fixes

* **ui:** line up grid cards and text fields with consistent spacing ([#320](https://github.com/OneLiteFeatherNET/stelaris/issues/320)) ([0ce840f](https://github.com/OneLiteFeatherNET/stelaris/commit/0ce840f810d83f30353fe5e6940bc1ccd38b2038))
* **ui:** unify add, save and help actions across pages ([#324](https://github.com/OneLiteFeatherNET/stelaris/issues/324)) ([9813f95](https://github.com/OneLiteFeatherNET/stelaris/commit/9813f9526c6b521eee214ad65d5b5c62ce8324da))


### Performance Improvements

* **sound:** keep the waveform of a sound file instead of its audio ([#323](https://github.com/OneLiteFeatherNET/stelaris/issues/323)) ([d5b7689](https://github.com/OneLiteFeatherNET/stelaris/commit/d5b768948682e644bbf602f7012ff20b14e528bd))

## [1.11.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.10.0...v1.11.0) (2026-11-08)


### Features

* **build:** build, test locally and publish versions on the generator page ([#310](https://github.com/OneLiteFeatherNET/stelaris/issues/310)) ([4134196](https://github.com/OneLiteFeatherNET/stelaris/commit/41341966968dae40f8fe9293f1ca9d3a4feafebe))
* **chart:** let a deployment switch the generator demo off ([#315](https://github.com/OneLiteFeatherNET/stelaris/issues/315)) ([4618a54](https://github.com/OneLiteFeatherNET/stelaris/commit/4618a5482c5a2a47c320d25b141ea2c26c4a0b39))

## [1.10.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.9.0...v1.10.0) (2026-11-06)


### Features

* **expression:** try values in the preview instead of a separate Test tab ([#301](https://github.com/OneLiteFeatherNET/stelaris/issues/301)) ([910ab4c](https://github.com/OneLiteFeatherNET/stelaris/commit/910ab4c4f104cda894e948c396e8b7a7b4ad01cd))
* **font:** add texture upload ([#305](https://github.com/OneLiteFeatherNET/stelaris/issues/305)) ([b7885bd](https://github.com/OneLiteFeatherNET/stelaris/commit/b7885bdbc27c6f6ac068d64a15177be173ddea1e))
* **function:** live preview instead of the Test tab ([#303](https://github.com/OneLiteFeatherNET/stelaris/issues/303)) ([26b9c1b](https://github.com/OneLiteFeatherNET/stelaris/commit/26b9c1b469ff80a1c6f6865169ebc3af86e23132))
* **meta:** add pack meta tab to the project dialog ([#307](https://github.com/OneLiteFeatherNET/stelaris/issues/307)) ([e3163f2](https://github.com/OneLiteFeatherNET/stelaris/commit/e3163f27330a4cd7bb5e89c67f26a5703765f683))
* **navigation:** move settings into the rail and switch projects from the badge ([#300](https://github.com/OneLiteFeatherNET/stelaris/issues/300)) ([b3d5fc2](https://github.com/OneLiteFeatherNET/stelaris/commit/b3d5fc2082dff9515de097cbf9f3c158768d8f21))
* **pack:** add icon upload ([#308](https://github.com/OneLiteFeatherNET/stelaris/issues/308)) ([6a058d4](https://github.com/OneLiteFeatherNET/stelaris/commit/6a058d4a1f284a555f484893f0846f6e02c6bfcf))
* **pack:** add the pack meta client api ([#306](https://github.com/OneLiteFeatherNET/stelaris/issues/306)) ([e10ad44](https://github.com/OneLiteFeatherNET/stelaris/commit/e10ad44f9b35a3fd107be0cf60cad5bc847f0231))


### Bug Fixes

* **base:** fade deferred pages in instead of flashing the placeholder ([#298](https://github.com/OneLiteFeatherNET/stelaris/issues/298)) ([0452611](https://github.com/OneLiteFeatherNET/stelaris/commit/04526112f6d732f928a44b0179981877b9fe3328))
* **deps:** update dependency go_router to ^18.1.3 ([#311](https://github.com/OneLiteFeatherNET/stelaris/issues/311)) ([99c3dad](https://github.com/OneLiteFeatherNET/stelaris/commit/99c3dad1c989ab1f7a37757b26774eb428b30e0a))
* **function:** cache regexp values to avoid new references ([bb3876a](https://github.com/OneLiteFeatherNET/stelaris/commit/bb3876ae0bf6e36af612807a4dba507345994e59))
* **navigation:** make the rail settings entry behave like a destination ([#312](https://github.com/OneLiteFeatherNET/stelaris/issues/312)) ([dfd53a6](https://github.com/OneLiteFeatherNET/stelaris/commit/dfd53a6ef0e408128d58a7adb013883c15e4b9eb))


### Performance Improvements

* **expression:** reload the catalog only for a changed signature and don't block the save on it ([#304](https://github.com/OneLiteFeatherNET/stelaris/issues/304)) ([fc6c7a1](https://github.com/OneLiteFeatherNET/stelaris/commit/fc6c7a15e32446a442a5589d3ee8b9019ab017e3))

## [1.9.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.8.2...v1.9.0) (2026-11-02)


### Features

* **asset:** add a models page with 3D preview, uploads and versions ([#289](https://github.com/OneLiteFeatherNET/stelaris/issues/289)) ([30f94cb](https://github.com/OneLiteFeatherNET/stelaris/commit/30f94cb673611477930ee89df528eb74ed31b036))
* **base:** add detail page building blocks for the expression pages ([#291](https://github.com/OneLiteFeatherNET/stelaris/issues/291)) ([c8d7461](https://github.com/OneLiteFeatherNET/stelaris/commit/c8d746187dc3257173b83dc5dddb2a6edbf94c32))
* **expression:** define, edit and test project functions ([#293](https://github.com/OneLiteFeatherNET/stelaris/issues/293)) ([53459a3](https://github.com/OneLiteFeatherNET/stelaris/commit/53459a35ff751de1c660ee38bd1b4bf4e97c4ad6))
* **expression:** list, edit and test evalex expressions ([#292](https://github.com/OneLiteFeatherNET/stelaris/issues/292)) ([8a9f343](https://github.com/OneLiteFeatherNET/stelaris/commit/8a9f3430fd1c7ef387bc1b5147a78370bd4d970b))


### Bug Fixes

* **asset:** align the models page header with the other list pages ([#294](https://github.com/OneLiteFeatherNET/stelaris/issues/294)) ([3919f45](https://github.com/OneLiteFeatherNET/stelaris/commit/3919f45225a0168762a86f46feb0870d7982ac7c))
* **expression:** align the function picker with the component picker ([#295](https://github.com/OneLiteFeatherNET/stelaris/issues/295)) ([36c1e3e](https://github.com/OneLiteFeatherNET/stelaris/commit/36c1e3e2fa83159ad34056cd95e8b7e970748e90))
* **expression:** validate variable values against their type ([#296](https://github.com/OneLiteFeatherNET/stelaris/issues/296)) ([1d8ff32](https://github.com/OneLiteFeatherNET/stelaris/commit/1d8ff32b59de474b9ac3fe009773d3e0690ed70c))

## [1.8.2](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.8.1...v1.8.2) (2026-10-27)


### Bug Fixes

* **deferred:** recover from failed chunk loads and defer the detail pages ([#283](https://github.com/OneLiteFeatherNET/stelaris/issues/283)) ([91c2141](https://github.com/OneLiteFeatherNET/stelaris/commit/91c21412af11140a843661fd5dd120b832a274f1))
* **navigation:** keep the rail icons in one column while it collapses and expands ([#281](https://github.com/OneLiteFeatherNET/stelaris/issues/281)) ([6abd7ad](https://github.com/OneLiteFeatherNET/stelaris/commit/6abd7ad2eb6f4938a2d7554d02400aced7797510))

## [1.8.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.8.0...v1.8.1) (2026-10-24)


### Bug Fixes

* **deps:** update dependency web to ^1.1.2 ([#279](https://github.com/OneLiteFeatherNET/stelaris/issues/279)) ([310d06f](https://github.com/OneLiteFeatherNET/stelaris/commit/310d06fc2f6ff7d2d339a45efd5d7ffea7a13e46))
* **deps:** update to Flutter 3.47.8 ([7d9fb04](https://github.com/OneLiteFeatherNET/stelaris/commit/7d9fb04991e3005aef623d7a87e21be73f5cbe36))

## [1.8.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.7.1...v1.8.0) (2026-10-20)


### Features

* **base:** pop the unsaved-changes dot in with a single pulse ([#269](https://github.com/OneLiteFeatherNET/stelaris/issues/269)) ([6675613](https://github.com/OneLiteFeatherNET/stelaris/commit/6675613d13589bfcb202b0804801a78a44f3ded1))


### Bug Fixes

* **item:** improve enchantment loading ([#274](https://github.com/OneLiteFeatherNET/stelaris/issues/274)) ([18c9072](https://github.com/OneLiteFeatherNET/stelaris/commit/18c907264327403fdc5107b3ebc8ce8ed9840666))
* **item:** keep form edits and the selection while lore lines change ([#276](https://github.com/OneLiteFeatherNET/stelaris/issues/276)) ([d787e88](https://github.com/OneLiteFeatherNET/stelaris/commit/d787e88e5b26355c1bde74851324fdb973325338))
* **item:** keep form edits and the selection while more lore lines load ([#273](https://github.com/OneLiteFeatherNET/stelaris/issues/273)) ([8790f9d](https://github.com/OneLiteFeatherNET/stelaris/commit/8790f9d2802c2791ca98c5e53b9c1dead5b49474))
* **sound:** keep form edits and the selection while sound files change ([#275](https://github.com/OneLiteFeatherNET/stelaris/issues/275)) ([3be5b76](https://github.com/OneLiteFeatherNET/stelaris/commit/3be5b76df09e42c2d5659c32ce5dc83aa427d73a))
* **state:** keep loading further pages of a list and of a font's chars ([#268](https://github.com/OneLiteFeatherNET/stelaris/issues/268)) ([f475043](https://github.com/OneLiteFeatherNET/stelaris/commit/f475043067eb420f5e047b7b12a7b0106ee40092))
* **state:** remove deleted models by id and keep the attribute selection ([#271](https://github.com/OneLiteFeatherNET/stelaris/issues/271)) ([ea68347](https://github.com/OneLiteFeatherNET/stelaris/commit/ea68347e50a800ec73cf31f593aafe1a519452ef))

## [1.7.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.7.0...v1.7.1) (2026-10-19)


### Bug Fixes

* **advancement:** use the shared decimal format for the advancement position ([#264](https://github.com/OneLiteFeatherNET/stelaris/issues/264)) ([fafce34](https://github.com/OneLiteFeatherNET/stelaris/commit/fafce3491dd030fc9de7a589ed0756595ceed28c))
* **advancement:** use the shared decimal format for the position ([fafce34](https://github.com/OneLiteFeatherNET/stelaris/commit/fafce3491dd030fc9de7a589ed0756595ceed28c))
* **model:** collapse the detail header actions before they overflow ([#267](https://github.com/OneLiteFeatherNET/stelaris/issues/267)) ([b6b14d8](https://github.com/OneLiteFeatherNET/stelaris/commit/b6b14d83f1bd57b6d135732bd0e8c06589a9f406))
* **state:** persist only when the stored settings change and keep other storage entries on delete ([#266](https://github.com/OneLiteFeatherNET/stelaris/issues/266)) ([c5f7f68](https://github.com/OneLiteFeatherNET/stelaris/commit/c5f7f68bfcc51863ae5498863d8087630cc67d22))

## [1.7.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.6.0...v1.7.0) (2026-10-18)


### Features

* **base:** search the options of long choice lists ([#259](https://github.com/OneLiteFeatherNET/stelaris/issues/259)) ([f06671d](https://github.com/OneLiteFeatherNET/stelaris/commit/f06671dbd03ad44b459cd4457deb87628e925328))
* **component:** suggest registry entries in key fields ([#257](https://github.com/OneLiteFeatherNET/stelaris/issues/257)) ([3c1dd6b](https://github.com/OneLiteFeatherNET/stelaris/commit/3c1dd6b98c37a3e9349ac9ff83a1d236d17fb5c2))
* **sound:** suggest sound events for the name of an event ([#260](https://github.com/OneLiteFeatherNET/stelaris/issues/260)) ([0612b64](https://github.com/OneLiteFeatherNET/stelaris/commit/0612b642fe6f8f10e217d79bf8286534a3e9c60f))

## [1.6.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.5.0...v1.6.0) (2026-10-18)


### Features

* **app:** improve layout ([3f1cefb](https://github.com/OneLiteFeatherNET/stelaris/commit/3f1cefb81d992d4d277facde878798ebcd33c53a))
* **auth:** sign in with OpenID Connect ([#178](https://github.com/OneLiteFeatherNET/stelaris/issues/178)) ([e20a294](https://github.com/OneLiteFeatherNET/stelaris/commit/e20a2948fdbc731fe8050e220995d0816cd9e7a6))
* **base:** edit detail page fields on cards and in dialogs ([#234](https://github.com/OneLiteFeatherNET/stelaris/issues/234)) ([c729044](https://github.com/OneLiteFeatherNET/stelaris/commit/c7290442427cf9ea36b6547d5e057cb918d2e19b))
* **component:** add a minimessage parser ([#224](https://github.com/OneLiteFeatherNET/stelaris/issues/224)) ([d39296b](https://github.com/OneLiteFeatherNET/stelaris/commit/d39296bc08feef771b6a92605a116eb312e1faef))
* **component:** convert minimessage to vanilla json text components ([f68f19d](https://github.com/OneLiteFeatherNET/stelaris/commit/f68f19da1445dc6e3fb337e4c0195679487aa578))
* **component:** custom book editor ([#227](https://github.com/OneLiteFeatherNET/stelaris/issues/227)) ([4fcff25](https://github.com/OneLiteFeatherNET/stelaris/commit/4fcff25a0fe51faeb5af1d178915c1c4acbc9e59))
* **component:** preview, hex colors and longer gradients in the minimessage editor ([#235](https://github.com/OneLiteFeatherNET/stelaris/issues/235)) ([eab5c40](https://github.com/OneLiteFeatherNET/stelaris/commit/eab5c40ee220958e001790d7d18213be4317b150))
* **copy:** add option to copy models ([#207](https://github.com/OneLiteFeatherNET/stelaris/issues/207)) ([ca07df9](https://github.com/OneLiteFeatherNET/stelaris/commit/ca07df933bbf64d30c5da0f41b7bb5e7a3a172a8))
* **detail:** merge single-field tabs and give tabs stable ids ([#198](https://github.com/OneLiteFeatherNET/stelaris/issues/198)) ([99721ee](https://github.com/OneLiteFeatherNET/stelaris/commit/99721eea6f1f7259333f54310a6f19c62d316c49))
* **dialog:** add name confirmation to delete a model ([#183](https://github.com/OneLiteFeatherNET/stelaris/issues/183)) ([615e08d](https://github.com/OneLiteFeatherNET/stelaris/commit/615e08df6a8e4fb0b0cb0d8260cfe0be12d0292f))
* **input:** suggest minecraft materials in id fields ([#219](https://github.com/OneLiteFeatherNET/stelaris/issues/219)) ([2ff36a5](https://github.com/OneLiteFeatherNET/stelaris/commit/2ff36a5afeaad126d3d8c591625421842d9bcc7e))
* **item:** add component usage ([#210](https://github.com/OneLiteFeatherNET/stelaris/issues/210)) ([8e8d78f](https://github.com/OneLiteFeatherNET/stelaris/commit/8e8d78f57f5db8394d86c406870872eb4ac68b9a))
* **item:** add optional component fields from chips ([#228](https://github.com/OneLiteFeatherNET/stelaris/issues/228)) ([454766c](https://github.com/OneLiteFeatherNET/stelaris/commit/454766c5155012ae8d0555ef6180b991f9d304a5))
* **item:** edit text components with the minimessage editor ([2991c6c](https://github.com/OneLiteFeatherNET/stelaris/commit/2991c6ce724ccbbe6e0c6768f0c5fac04a827a25))
* **lore:** edit lines with a minimessage toolbar ([#225](https://github.com/OneLiteFeatherNET/stelaris/issues/225)) ([ad80ef2](https://github.com/OneLiteFeatherNET/stelaris/commit/ad80ef27d06c408dea39aac2e66b508ecd6e4885))
* **model:** add info chip widget ([#182](https://github.com/OneLiteFeatherNET/stelaris/issues/182)) ([192f589](https://github.com/OneLiteFeatherNET/stelaris/commit/192f589489f29a6096f6447c4a6ecc6c48c2d86f))
* **model:** add info dialog ([#181](https://github.com/OneLiteFeatherNET/stelaris/issues/181)) ([3e04f0f](https://github.com/OneLiteFeatherNET/stelaris/commit/3e04f0f323d317d5ae1503e2bdcbd8a40ef1350a))
* **model:** overhaul comment field ([#197](https://github.com/OneLiteFeatherNET/stelaris/issues/197)) ([0c0c9fe](https://github.com/OneLiteFeatherNET/stelaris/commit/0c0c9feff7773539f808fb5f263481f1a222cfd1))
* **navigation:** draw the rail icons from Minecraft ([#190](https://github.com/OneLiteFeatherNET/stelaris/issues/190)) ([1758a1f](https://github.com/OneLiteFeatherNET/stelaris/commit/1758a1f13ae7d83188907be66bf8572549f6c1ad))
* **navigation:** draw the rail icons from Minecraft ([#191](https://github.com/OneLiteFeatherNET/stelaris/issues/191)) ([1758a1f](https://github.com/OneLiteFeatherNET/stelaris/commit/1758a1f13ae7d83188907be66bf8572549f6c1ad))
* **page:** add note usage to attributes and sound entities ([#203](https://github.com/OneLiteFeatherNET/stelaris/issues/203)) ([47766db](https://github.com/OneLiteFeatherNET/stelaris/commit/47766db2a32daa859209396957f737ade1f5b657))
* **palette:** run commands and jump anywhere with Ctrl+K ([#192](https://github.com/OneLiteFeatherNET/stelaris/issues/192)) ([61907ab](https://github.com/OneLiteFeatherNET/stelaris/commit/61907ab17b2fb255f501fbd5644f5753b3b414de))
* **search:** overhauled search logic and widget ([#185](https://github.com/OneLiteFeatherNET/stelaris/issues/185)) ([85a2c77](https://github.com/OneLiteFeatherNET/stelaris/commit/85a2c77ed378f7925ea444fb21f14bdf6dec5844))
* **settings:** redesign the settings dialog ([#242](https://github.com/OneLiteFeatherNET/stelaris/issues/242)) ([f3e6a3f](https://github.com/OneLiteFeatherNET/stelaris/commit/f3e6a3f752a44bc9d55204f189ea44e7d155d8d0))
* **state:** improve async redux flow and stability ([#173](https://github.com/OneLiteFeatherNET/stelaris/issues/173)) ([ddf8c30](https://github.com/OneLiteFeatherNET/stelaris/commit/ddf8c3044de81c22a7f8d6c3adfbd4d495411875))


### Bug Fixes

* **action:** avoid double model copy ([#184](https://github.com/OneLiteFeatherNET/stelaris/issues/184)) ([e0ccb2e](https://github.com/OneLiteFeatherNET/stelaris/commit/e0ccb2e82b2466ca55d19835866c30e8b9b7ef6f))
* **advancement:** show the preview placeholder and clarify the card texts ([#245](https://github.com/OneLiteFeatherNET/stelaris/issues/245)) ([139b69c](https://github.com/OneLiteFeatherNET/stelaris/commit/139b69cfe890e691966d036a893c6258ac3317fa))
* **advancement:** validate the position and background and drop the background of a child ([#246](https://github.com/OneLiteFeatherNET/stelaris/issues/246)) ([6194878](https://github.com/OneLiteFeatherNET/stelaris/commit/6194878d8fcfb16416f4f01a3cc6646c23d21be1))
* **app:** remove reference to missing SmoothWheelBinding ([8a218e8](https://github.com/OneLiteFeatherNET/stelaris/commit/8a218e8098c48cabb2f29bc7b71d2a404b1faa4b))
* **attribute:** validate the maximum and accept decimal values ([#256](https://github.com/OneLiteFeatherNET/stelaris/issues/256)) ([10b614e](https://github.com/OneLiteFeatherNET/stelaris/commit/10b614ed130e8725823ed2c9972309e37620c9a0))
* **card:** align the advancement flags and even out card heights ([#244](https://github.com/OneLiteFeatherNET/stelaris/issues/244)) ([756b114](https://github.com/OneLiteFeatherNET/stelaris/commit/756b114e32cf92c224607633bece557270eb2b84))
* **chip:** increase fontSize by one ([5e8d2de](https://github.com/OneLiteFeatherNET/stelaris/commit/5e8d2dec2dac7b5cfe10f4067a6eb41d79141bc3))
* **command:** improve button sizing ([b658b4d](https://github.com/OneLiteFeatherNET/stelaris/commit/b658b4d71e21a6a6911e25fbdb2fa7545b290364))
* **command:** improve widget spacing ([#180](https://github.com/OneLiteFeatherNET/stelaris/issues/180)) ([63ddfc9](https://github.com/OneLiteFeatherNET/stelaris/commit/63ddfc91e9905200571a0cd522995bb1862ae0c8))
* **component:** draw underlines and strikethroughs thick enough to see ([24e0f52](https://github.com/OneLiteFeatherNET/stelaris/commit/24e0f522d71d7a5c83a7ca88ae02ff40a189c54c))
* **component:** render rainbows and gradients like in game ([#226](https://github.com/OneLiteFeatherNET/stelaris/issues/226)) ([74f04e5](https://github.com/OneLiteFeatherNET/stelaris/commit/74f04e5f2b191db3026ef9883af6858efb5f47ca))
* **deps:** update dependency async_redux to ^29.2.2 ([#217](https://github.com/OneLiteFeatherNET/stelaris/issues/217)) ([6ee2728](https://github.com/OneLiteFeatherNET/stelaris/commit/6ee27282b6576eeeee7b3e2fc885dca203c80a6e))
* **deps:** update dependency async_redux to ^29.2.3 ([#238](https://github.com/OneLiteFeatherNET/stelaris/issues/238)) ([74873a8](https://github.com/OneLiteFeatherNET/stelaris/commit/74873a8537615b7723ed8e4b1fc42628f0ae55ed))
* **deps:** update dependency async_redux to v29 ([#208](https://github.com/OneLiteFeatherNET/stelaris/issues/208)) ([0255a5d](https://github.com/OneLiteFeatherNET/stelaris/commit/0255a5d40a060109b55899276e34099f14328bcd))
* **deps:** update dependency go_router to ^18.0.2 ([#196](https://github.com/OneLiteFeatherNET/stelaris/issues/196)) ([8088a45](https://github.com/OneLiteFeatherNET/stelaris/commit/8088a458a43f1933fb2b2f8c5fea590b1b353ea3))
* **deps:** update dependency material_ui to ^1.5.0 ([#201](https://github.com/OneLiteFeatherNET/stelaris/issues/201)) ([1707939](https://github.com/OneLiteFeatherNET/stelaris/commit/170793959faed00d295cecc5002fbd4ff56167d1))
* **deps:** update dependency url_launcher to ^6.3.3 ([#206](https://github.com/OneLiteFeatherNET/stelaris/issues/206)) ([42f2ce3](https://github.com/OneLiteFeatherNET/stelaris/commit/42f2ce39dcbce6d7d75e84e747dbe2be7f3f4c20))
* **dialog:** improve color usage between themes ([7271b22](https://github.com/OneLiteFeatherNET/stelaris/commit/7271b227ef03211f76d998ad3f5a0de2983b4bd4))
* **enchantment:** limit level input to the maximum of a short ([#193](https://github.com/OneLiteFeatherNET/stelaris/issues/193)) ([8642e67](https://github.com/OneLiteFeatherNET/stelaris/commit/8642e676614be3dd65d47e3279555c98f20d802f))
* **font:** create new fonts as a bitmap with the default height ([#255](https://github.com/OneLiteFeatherNET/stelaris/issues/255)) ([ac32c6b](https://github.com/OneLiteFeatherNET/stelaris/commit/ac32c6bf27a998ae24aff6977e8bdf142dd12660))
* **font:** keep the ascent at most the height ([#254](https://github.com/OneLiteFeatherNET/stelaris/issues/254)) ([056a7cb](https://github.com/OneLiteFeatherNET/stelaris/commit/056a7cbc62ba804ddebc807ff15681724b6fcf6f))
* **font:** require a positive height and allow a negative ascent ([#253](https://github.com/OneLiteFeatherNET/stelaris/issues/253)) ([0581ea2](https://github.com/OneLiteFeatherNET/stelaris/commit/0581ea238376c2413d8b2adf98f68454f0c62982))
* **font:** show chars as filled cards and remove the unused entry actions ([#249](https://github.com/OneLiteFeatherNET/stelaris/issues/249)) ([639137d](https://github.com/OneLiteFeatherNET/stelaris/commit/639137ded5cbbddc8d5194f318d96c1975834983))
* **input:** allow clearing text fields and ignore unchanged values ([6569e80](https://github.com/OneLiteFeatherNET/stelaris/commit/6569e8016a4bc27933290b17c9b3926bd30677cd))
* **input:** stop input filters from dropping valid characters ([5320d1a](https://github.com/OneLiteFeatherNET/stelaris/commit/5320d1ae5e0a8cb572ac5f8c57e67c160f3ec48b))
* **item:** improve component loading ([#212](https://github.com/OneLiteFeatherNET/stelaris/issues/212)) ([0108214](https://github.com/OneLiteFeatherNET/stelaris/commit/010821488df6a9d2f32d5f21614e8e59b0f958e1))
* **item:** keep the level dialog open when the level is invalid ([#237](https://github.com/OneLiteFeatherNET/stelaris/issues/237)) ([64c26cd](https://github.com/OneLiteFeatherNET/stelaris/commit/64c26cd9369fe5087fe005b7e05de12229dba1b0))
* **item:** take stored enchantments from the enchantments tab ([43e0657](https://github.com/OneLiteFeatherNET/stelaris/commit/43e06579051e9af1980816ed78816a24bf1c6051))
* **item:** unify the item cards and drop redundant edit buttons ([#248](https://github.com/OneLiteFeatherNET/stelaris/issues/248)) ([9c879de](https://github.com/OneLiteFeatherNET/stelaris/commit/9c879de4b8d6e3cf6e64026a04b709b64448c7d6))
* **notes:** show the error when saving notes fails ([#232](https://github.com/OneLiteFeatherNET/stelaris/issues/232)) ([ab18e55](https://github.com/OneLiteFeatherNET/stelaris/commit/ab18e551ed99d1c3d1c8d0afd6ce071c4729bf7c))
* **page:** add missing padding ([78fc357](https://github.com/OneLiteFeatherNET/stelaris/commit/78fc3577b12daa7324cca8fbf7d5680082bb9275))
* **problem:** migrate to freezed model to avoid equality and other issues ([c7a52f2](https://github.com/OneLiteFeatherNET/stelaris/commit/c7a52f2c631a1b4ebe027b187234dbc53568410e))
* **setting:** use outlined icon instead of the regular variant ([3fb39f7](https://github.com/OneLiteFeatherNET/stelaris/commit/3fb39f796dfa28f9257fcd798e4820eb1a0fbe88))
* **sound:** unify the sound file cards and fix the loading footer ([#250](https://github.com/OneLiteFeatherNET/stelaris/issues/250)) ([bb9939e](https://github.com/OneLiteFeatherNET/stelaris/commit/bb9939e8ff963389a425076e4832da170f57171a))
* **sound:** validate the sound file name and widen the pitch range ([#252](https://github.com/OneLiteFeatherNET/stelaris/issues/252)) ([d15dcb6](https://github.com/OneLiteFeatherNET/stelaris/commit/d15dcb69e47a22fe7d02d9e4c8a6c287b98b9f06))
* **state:** avoid naming typo and add error resilience ([08c567a](https://github.com/OneLiteFeatherNET/stelaris/commit/08c567aee0bf4524a602443bcdc415f55bbfdc0e))
* **state:** show backend errors when creating or saving ([#233](https://github.com/OneLiteFeatherNET/stelaris/issues/233)) ([8d5eef6](https://github.com/OneLiteFeatherNET/stelaris/commit/8d5eef6e81df04e3d1777d94850be271a4975710))
* **theme:** improve text theme copy to avoid black text ([7b52e7c](https://github.com/OneLiteFeatherNET/stelaris/commit/7b52e7c68906a46622a7c0487f59b57baac4a228))


### Performance Improvements

* **advancement:** rebuild the detail page only when its data changes ([11dbd43](https://github.com/OneLiteFeatherNET/stelaris/commit/11dbd431cd32e47bae55af8ef0c6ac62aaa76c45))

## [1.5.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.4.1...v1.5.0) (2026-09-14)


### Features

* **error:** add problem detail handling ([#169](https://github.com/OneLiteFeatherNET/stelaris/issues/169)) ([d77de65](https://github.com/OneLiteFeatherNET/stelaris/commit/d77de65396b6e128ac01a460c38a909cbb8261a4))
* **model:** add key field ([#162](https://github.com/OneLiteFeatherNET/stelaris/issues/162)) ([53883f5](https://github.com/OneLiteFeatherNET/stelaris/commit/53883f540590592bdc74e8dd110467530146661b))

## [1.4.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.4.0...v1.4.1) (2026-09-14)


### Bug Fixes

* **model:** use hoverEffect from Material 3 ([#168](https://github.com/OneLiteFeatherNET/stelaris/issues/168)) ([e40be73](https://github.com/OneLiteFeatherNET/stelaris/commit/e40be73548e71713453b69a3f45bc011e3cda0c8))
* **route:** add usage of ShellRoute ([#167](https://github.com/OneLiteFeatherNET/stelaris/issues/167)) ([2bde2db](https://github.com/OneLiteFeatherNET/stelaris/commit/2bde2db9185b1857b055dd2012c964ee31c60509))
* **tab:** improve focus traversal ([#165](https://github.com/OneLiteFeatherNET/stelaris/issues/165)) ([69f12b2](https://github.com/OneLiteFeatherNET/stelaris/commit/69f12b29d3d05b22a0df5674bee2efeadc22a595))
* **view:** use horizontal spacing instead of vertical ([6d68b31](https://github.com/OneLiteFeatherNET/stelaris/commit/6d68b313c898bf091e0cbdd43da3b638249952bd))

## [1.4.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.3.3...v1.4.0) (2026-09-05)


### Features

* **project:** allow the edit of projects ([#149](https://github.com/OneLiteFeatherNET/stelaris/issues/149)) ([13bc128](https://github.com/OneLiteFeatherNET/stelaris/commit/13bc128a0d4816a28072ed9e925101bdc105fa7f))


### Bug Fixes

* **deps:** update dependency dio to ^5.11.1 ([#155](https://github.com/OneLiteFeatherNET/stelaris/issues/155)) ([8d98de3](https://github.com/OneLiteFeatherNET/stelaris/commit/8d98de39be232c694bd00b623711c8bae5fbaf3a))
* **deps:** update patch updates ([6e42dce](https://github.com/OneLiteFeatherNET/stelaris/commit/6e42dce3aefaa104f9b58f6f119fe9db462f08dc))
* **deps:** update patch updates (patch) ([#154](https://github.com/OneLiteFeatherNET/stelaris/issues/154)) ([6e42dce](https://github.com/OneLiteFeatherNET/stelaris/commit/6e42dce3aefaa104f9b58f6f119fe9db462f08dc))
* **project:** redirect to project selection if no project is selected ([#156](https://github.com/OneLiteFeatherNET/stelaris/issues/156)) ([64c4c98](https://github.com/OneLiteFeatherNET/stelaris/commit/64c4c98d874e16618bb872222d411858f23b6d83))

## [1.3.3](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.3.2...v1.3.3) (2026-08-27)


### Bug Fixes

* **font:** add projectId to font deletion ([#147](https://github.com/OneLiteFeatherNET/stelaris/issues/147)) ([bbe35f6](https://github.com/OneLiteFeatherNET/stelaris/commit/bbe35f60f028dcdf8a7035862150159e5826c3d3))

## [1.3.2](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.3.1...v1.3.2) (2026-08-26)


### Bug Fixes

* **ci:** publish the Helm chart only after the image ([#136](https://github.com/OneLiteFeatherNET/stelaris/issues/136)) ([a942da4](https://github.com/OneLiteFeatherNET/stelaris/commit/a942da42c4b2c648e674317b00fed2c83fc707dc))
* **item:** implement missing lore reorder ([#146](https://github.com/OneLiteFeatherNET/stelaris/issues/146)) ([54a8393](https://github.com/OneLiteFeatherNET/stelaris/commit/54a839344cef5d74999184e751d021508b62f70e))
* **project:** improve regex handling for project key input ([#143](https://github.com/OneLiteFeatherNET/stelaris/issues/143)) ([c062e22](https://github.com/OneLiteFeatherNET/stelaris/commit/c062e222ce53e544fce838424bdff63b089acace))

## [1.3.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.3.0...v1.3.1) (2026-08-25)


### Bug Fixes

* **build:** send projectId when downloading a generated code base ([#134](https://github.com/OneLiteFeatherNET/stelaris/issues/134)) ([6e36c5d](https://github.com/OneLiteFeatherNET/stelaris/commit/6e36c5d4a3a8f85af46d37e59294c929ae76efe7))

## [1.3.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.2.0...v1.3.0) (2026-08-24)


### Features

* **project:** add switch dialog ([a3b357e](https://github.com/OneLiteFeatherNET/stelaris/commit/a3b357ed7db710eac0698dfa0b197fb08b901c80))

## [1.2.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.1.1...v1.2.0) (2026-08-24)


### Features

* wire project id into models ([#129](https://github.com/OneLiteFeatherNET/stelaris/issues/129)) ([de79215](https://github.com/OneLiteFeatherNET/stelaris/commit/de792153025a83a5abb7bb1117f5d457a42c44e4))

## [1.1.1](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.1.0...v1.1.1) (2026-08-23)


### Bug Fixes

* **docker:** make the deployed image actually boot ([#128](https://github.com/OneLiteFeatherNET/stelaris/issues/128)) ([54f63b6](https://github.com/OneLiteFeatherNET/stelaris/commit/54f63b69ee2fe42c2f5e46ab5b36a40d5f8d4012))

## [1.1.0](https://github.com/OneLiteFeatherNET/stelaris/compare/v1.0.0...v1.1.0) (2026-08-23)


### Features

* **api:** add project client and wire api calls ([#123](https://github.com/OneLiteFeatherNET/stelaris/issues/123)) ([7411369](https://github.com/OneLiteFeatherNET/stelaris/commit/74113691cd2db1b787c35dbdf9bcf46a3dadc679))
* **deferred:** add defferred load ([#114](https://github.com/OneLiteFeatherNET/stelaris/issues/114)) ([54b21c1](https://github.com/OneLiteFeatherNET/stelaris/commit/54b21c1a2f3a8a6df995bd10dce5625884b2acfa))
* **docker:** serve the web bundle from a hardened nginx image ([#124](https://github.com/OneLiteFeatherNET/stelaris/issues/124)) ([d506f6a](https://github.com/OneLiteFeatherNET/stelaris/commit/d506f6a635c68aebe75b76255ab3297fcfb50949))
* **helm:** add a chart that deploys the UI to Kubernetes ([#125](https://github.com/OneLiteFeatherNET/stelaris/issues/125)) ([ac6a025](https://github.com/OneLiteFeatherNET/stelaris/commit/ac6a025dd801933554e388efb2bfe08a9392555a))
* **release:** version pubspec, the app and the chart from one release ([#127](https://github.com/OneLiteFeatherNET/stelaris/issues/127)) ([cccc85f](https://github.com/OneLiteFeatherNET/stelaris/commit/cccc85f0fc9c53670152ba883b7156f1bd0c344b))


### Bug Fixes

* avoid deprecated code parts ([#122](https://github.com/OneLiteFeatherNET/stelaris/issues/122)) ([edf0309](https://github.com/OneLiteFeatherNET/stelaris/commit/edf030933b3c8067f945263826be6d4b05cf7d0e))
