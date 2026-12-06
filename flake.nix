{
  outputs = { self }: {
    templates = {
      generic = {
        path = ./generic;
      };

      python = {
        path = ./python;
      };

      haskell = {
        path = ./haskell;
      };

      default = self.templates.generic;
    };
  };
}
