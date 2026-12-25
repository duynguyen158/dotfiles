{ config, lib, ... }:

let
  dirs = path:
    let entries = builtins.readDir path;
    in lib.filter (name: entries.${name} == "directory") (builtins.attrNames entries);
  collections = dirs ../skills;
  skills = group: map (name: {
    inherit name;
    source = ../skills + "/${group}/${name}";
  }) (dirs (../skills + "/${group}"));
  all = lib.concatMap skills collections;
  selected = lib.concatMap skills (lib.unique config.omp.skillCollections);
  root = ".omp/agent/skills";
  rules = ".omp/agent/rules";
  writing = lib.elem "core" config.omp.skillCollections;
  validSkill = { name, source }:
    builtins.match "[a-z0-9]+(-[a-z0-9]+)*" name != null
    && builtins.readDir source == { "SKILL.md" = "regular"; }
    && builtins.match "---\nname: ${name}\n${lib.optionalString (name == "write-clearly") "alwaysApply: true\n"}description: [^\n]+\n---\n\n# .+" (
      builtins.readFile (source + "/SKILL.md")
    ) != null;
in
{
  options.omp.skillCollections = lib.mkOption {
    type = lib.types.listOf (lib.types.enum collections);
    default = [ "core" "workflow" ];
    description = "Collections of user skills to expose to OMP.";
  };

  config = {
    assertions = [
      {
        assertion = lib.allUnique (map (skill: skill.name) all);
        message = "Shared skill names must be unique across collections.";
      }
      {
        assertion = builtins.all validSkill all;
        message = "Each shared skill needs a matching name and a single SKILL.md file.";
      }
    ];

    home.file = builtins.listToAttrs (
      map (skill: lib.nameValuePair "${root}/${skill.name}" { inherit (skill) source; }) selected
    ) // lib.optionalAttrs writing {
      "${rules}/shared-write-clearly.md".source = ../skills/core/write-clearly/SKILL.md;
    };

    # A backup suffix would otherwise let activation move a personal skill aside.
    home.activation.checkOmpSkills = lib.hm.dag.entryBefore [ "checkLinkTargets" ] (
      lib.optionalString (selected != [ ]) ''
        (
          for dir in "$HOME/.omp" "$HOME/.omp/agent" "$HOME/${root}" ${lib.optionalString writing ''"$HOME/${rules}"''}; do
            if [[ -L "$dir" || ( -e "$dir" && ! -d "$dir" ) ]]; then
              echo "Expected a real directory at $dir; leaving OMP skills alone." >&2
              exit 1
            fi
          done
          for name in ${lib.escapeShellArgs ((map (skill: "${root}/${skill.name}") selected)
            ++ lib.optional writing "${rules}/shared-write-clearly.md")}; do
            path="$HOME/$name"
            if [[ -L "$path" && $(readlink "$path") == ${builtins.storeDir}/*-home-manager-files/"$name" ]]; then
              continue
            fi
            if [[ -e "$path" || -L "$path" ]]; then
              echo "Refusing to replace an unmanaged OMP skill at $path." >&2
              exit 1
            fi
          done
        )
      ''
    );
  };
}
