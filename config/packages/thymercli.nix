{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
  pname = "thymercli";
  version = "e8b23cffd7c02a83c22b4be1da5b0ffec846af50"; # Ajuste para a tag/versão do repositório

  src = fetchFromGitHub {
    owner = "thymerapp";
    repo = "thymercli";
    rev = "${version}"; # Ou o hash de um commit específico
    hash = "sha256-sFABNXVsdVylZZGYw16FeshJjG1P1gmJwKZ3Vw6pNEs="; # Deixe vazio na 1ª tentativa para o Nix informar o hash real
  };

  vendorHash = "sha256-mNOI7mB5zTmzA3no0Sm/jHf9tM/NpOZ33hLtpUsgCJ4="; # Deixe vazio na 2ª tentativa (ou use `null` se não houver dependências externas)

  meta = with lib; {
    description = "MCP server and CLI for Thymer: connect AI agents and your terminal to your workspaces";
    homepage = "https://github.com/thymerapp/thymercli";
    license = licenses.mit;
  };
}

