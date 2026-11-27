{
  outputs = { self }: {
    templates = {
      generic = {
        path = ./generic;
      };

      python = {
        path = ./python;
      };

      default = self.templates.generic;
    };
  };
}
