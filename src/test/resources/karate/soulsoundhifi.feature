Feature: Test Soul Sound Hifi website

  Background:
    * call read('api.feature@Check soulsoundhifi.com.br availability')
    * configure driver = { type: 'chrome', headless: true }

  Scenario: Verify homepage title
    Given driver 'https://www.soulsoundhifi.com.br/'
    And match driver.title == 'SoulSound | Áudio Hi-Fi, Caixas Acústicas, DACs, Streamers e Home Theater'
    Then match true == true

  Scenario: Verificar exibicao do campo de Busca
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('.js-search-input.form-control.search-input.input_class').exists
    And match true == true

  Scenario: Verificar exibicao do carrinho de compras vazio
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('.js-utility-cart-icon.icon-inline.utility-icon.icon-lg').exists
    And match true == true

  Scenario: Verificar exibicao do menu de opcoes
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('.js-nav-desktop-color-container.nav-desktop-container.d-none.d-md-block').exists
    And match true == true


  Scenario: Verificar exibicao da opcao Inicio no menu de opcoes
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('/html/body/header/div[3]/div/div[2]/div/ul/li[1]')
    And match true == true

  Scenario: Verificar exibicao da opcao Produtos no menu de opcoes
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('/html/body/header/div[3]/div/div[2]/div/ul/li[2]')
    And match true == true

  Scenario: Verificar exibicao da opcao Contatos no menu de opcoes
    Given driver 'https://www.soulsoundhifi.com.br/'
    Then locate('/html/body/header/div[3]/div/div[2]/div/ul/li[3]')
    And match true == true

  Scenario: Validar expansao do menu Categorias
    Given driver 'https://www.soulsoundhifi.com.br/'
  # Clique no item de menu Categorias
    When locate('.js-desktop-nav-item.js-nav-main-item.js-item-subitems-desktop.nav-dropdown.nav-main-item.nav-item.item-with-subitems.pl-0').click()
  # Verifique se o dropdown foi exibido
    Then locate('.nav-desktop-list>.nav-item').exists
    And locate('.nav-desktop-list>.nav-item').visible
