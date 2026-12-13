{
  description = "bhavnicksm/skills — agent skills for systems, AI infra, and honest engineering";

  outputs = { self }:
    let
      entries = builtins.readDir ./skills;
      isSkillDir = name: type:
        type == "directory" && builtins.pathExists (./skills + "/${name}/SKILL.md");
      skillNames = builtins.filter (name: isSkillDir name entries.${name}) (builtins.attrNames entries);
    in
    {
      skillsDir = ./skills;
      inherit skillNames;

      homeManagerModules.default = { config, lib, ... }:
        let
          cfg = config.programs.bhavnicksm-skills;
          selected = if cfg.skills == null then skillNames else cfg.skills;
          mkLinks = prefix:
            builtins.listToAttrs (map (name: {
              name = "${prefix}/${name}";
              value = { source = ./skills + "/${name}"; };
            }) selected);
        in
        {
          options.programs.bhavnicksm-skills = {
            enable = lib.mkEnableOption "bhavnicksm/skills symlinks into ~/.agents/skills and ~/.claude/skills";
            skills = lib.mkOption {
              type = lib.types.nullOr (lib.types.listOf lib.types.str);
              default = null;
              description = "Subset of skill names to link; null links all promoted skills.";
            };
          };

          config = lib.mkIf cfg.enable {
            home.file = (mkLinks ".agents/skills") // (mkLinks ".claude/skills");
          };
        };
    };
}
