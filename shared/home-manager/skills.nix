{ config, lib, ... }:

let
  collections = builtins.fromJSON (builtins.readFile ../skills.json);
  names = lib.concatLists (builtins.attrValues collections);
  selected = lib.unique (lib.concatMap (group: collections.${group}) config.omp.skillCollections);
  entries = builtins.readDir ../skills;
  root = ".omp/agent/skills";
  source = name: ../skills + "/${name}";
  validSkill = name:
    builtins.match "[a-z0-9]+(-[a-z0-9]+)*" name != null
    && (entries.${name} or null) == "directory"
    && builtins.readDir (source name) == { "SKILL.md" = "regular"; }
    && builtins.match "---\nname: ${name}\ndescription: [^\n]+\n---\n\n# .+" (
      builtins.readFile (source name + "/SKILL.md")
    ) != null;
in
{
  options.omp.skillCollections = lib.mkOption {
    type = lib.types.listOf (lib.types.enum (builtins.attrNames collections));
    default = [ "core" "workflow" ];
    description = "Collections of user skills to expose to OMP.";
  };

  config = {
    assertions = [
      {
        assertion = lib.sort builtins.lessThan names == builtins.attrNames entries;
        message = "List each shared skill directory exactly once in shared/skills.json.";
      }
      {
        assertion = builtins.all validSkill names;
        message = "Each shared skill needs a matching name and a single SKILL.md file.";
      }
    ];

    home.file = builtins.listToAttrs (
      map (name: lib.nameValuePair "${root}/${name}" { source = source name; }) selected
    );

    # A backup suffix would otherwise let activation move a personal skill aside.
    home.activation.checkOmpSkills = lib.hm.dag.entryBefore [ "checkLinkTargets" ] (
      lib.optionalString (selected != [ ]) ''
        (
          for dir in "$HOME/.omp" "$HOME/.omp/agent" "$HOME/${root}"; do
            if [[ -L "$dir" || ( -e "$dir" && ! -d "$dir" ) ]]; then
              echo "Expected a real directory at $dir; leaving OMP skills alone." >&2
              exit 1
            fi
          done
          for name in ${lib.escapeShellArgs selected}; do
            path="$HOME/${root}/$name"
            if [[ -L "$path" && $(readlink "$path") == ${builtins.storeDir}/*-home-manager-files/${root}/"$name" ]]; then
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
