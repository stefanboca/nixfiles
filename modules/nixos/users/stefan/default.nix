{
  config,
  pkgs,
  self,
  ...
}: {
  imports = [
    self.nixosModules.catppuccin
    self.nixosModules.extensions
    self.nixosModules.presets
    self.inputs.nix-secrets.nixosModules.default
    ./desktop
  ];

  users.users.stefan = {
    description = "Stefan Boca";
    isNormalUser = true;
    shell = pkgs.fish;
    autoSubUidGidRange = true;
    extraGroups = [
      # keep-sorted start
      "audio"
      "dialout"
      "docker"
      "lp"
      "networkmanager"
      "podman"
      "scanner"
      "video"
      "virtualbox"
      "wheel"
      "wireshark"
      # keep-sorted end
    ];
  };

  security.nix-secrets = {
    recipientAliases = {
      "stefan-master-key" = "age1pq1u0ax5zknffqeghy5y2r9pzc8f86vrs5xpv5a43ggy6v9sdpr5emgdsarzaf9sgpqwk0j62es4w72c27gn78hksykk47jmsvj0cyz98w5y5pucf73ww6ejk3c5k5qwjl4x6rwddcxg5p0efcsr89kk6ymh3zpqa2taxpmyxz4f2cyx5kghxcag9ae656jvt9ey03yg4q32dgz00e8z0qfayfxp29q9f7fvhchju4hqcef3wkxtlfnrhncpl7njcq8z2h92pehpmump89rsd98ef7u90y5ejal5uwtgygj3uay20649yajypupwer2z2ytsfkrpgr2vxstrgj288mqeffkq8czqv66678lwjuca53379pz9at0sarvsg6vh53xrrgx0swp39hg9pfu4yj9l9rkse258cyqwqj3qk8u730c6z23et62t8zzn4shzk5xd8rlk7dm4yug7pmpet00v0hzmnpxxypupsd9y6mmklrnkr75yq7w9c90m7xf8ww55r5atp6mgptdyyndfvs36xs4tchnd33jns3k9rzyth7qpjutsfdrfgftdrr686zf7n2hw3lzdm6ayylnsu4e7mqn9hr58ategrdyxt95qgpt7wvr6xdhvycrtz0czkm27yvpdetf22jr3w3582pqqrzzy9cyt76d48s2dc3nyhp0e26nk6zcywx8e5evdcnuezr2yc73tvp9ddej4y22ajv5xpk8zn74xsvz25pazcwr5ynuvxgmzzy06wr0dwylkmpc222204lncsynh32fk3zwql4puycs3njdk8c3eg85ntrxcpy2yraermzyjdtyesyt29yhdhg8ec668c79y8mh2wy5kvt0csvxdw5hnzdl5wkdz7xp6gtjn9nr6s59kzewgyj25nxcha4s4lgv7fczkkxxz23u40yl93jjr43ycl7jsvukc5j2j99erz5qqnasdu83e7ejcdd4vpqy27wytwr8zqjqt3s6gvrjc2kmu4w8p4n6ecgxdnar58qu3rz6ze2xgrnpgduk4dlygd98kz0s0xge5xp979s3rc08z0dzyzsfee57sqz5g0cx2u8rhv4vzaymzcd90hqnlqwsv2k7ke2ysg6mscec9xmuzfstq9eqjzk2dsls5kjt78d387yfvecfkccd83g7k9enjzwrdgvkw3uuglut3vcv8ukqckz542ct4awz2pse0qrjwq4uuwux875mdr90dqe28ft5szss4z5z9ls890tgqenx3yxt23448a9h3mlxdhwynrc5r9glrhqlj2a3w5mj3kehswy4tdv4x5fk08zcl535hp6qc64mm3gergtp5trcc7atdxm2v0ch6qcg7srpa2erxpa637zds888qy8xhgwxct4kxhyn9yp9k4egryjkmzdchvp3rkjpf9yqtyedz67zmdwwk396shayhpjj2dqlwj4qapsnjywtd2akw6h2njgp2wclpfc3hrwyg28zyq6qp0dxf323kgjsr64yej55kcd00nundf8dn7r30v2svezf9cy2qj2ycjkvy6r0vpszpdgsfmzxd94h6f008dc2lx5ml7tcsr8qsr8gze849xsngdk8khh95j6qq58jkg2ruqr5jr3nmfqcq97v48zu8sxck5rknsfnxpc2qch0txa76egggws2gk5uzzp6s9fdyklly97d8uw0t794chu6p829gk8kk7yz326kcnskhlpvz4ah8t8sckq58dy67tz8mazntl6r2z0fr2aqhf45hlfngytre4x7we74v9r5l5k0kf53336qk2p93nslmpu4f67gu5tk0wzceuuhkmxqlqkl5rz4dmqrwdznk9t5nzdud9q2kndx4vp3pgq6kqx86jjm5yl5329pt84ftwyyar3g3pmrvcad4lrr3wf5c9lwxjuqcvclle5zg5u7rylkekns";
      "frobenius" = "age1pq1njxtcmgfqgvdchcuejgysz50657pducppj0j2kkake3ncsfcj34ydutjr6mlnzd37663kmrgjj6qq0pvk08e0zkvgdvu8cpj3qmursg5ehz64zqg324nf6w290pr07cshem92kfz0pq8c3g89g3z582x28vphrrw0vcap770ltxvm3sfk8rgw0kezxcg55f0fen5jesv8ct8vf9m7dq5nantefqrjqe2xxalxvds3psv9auy9jyh8hk957zsd0ur39d602rpkvepdhszh68axxperjmajwra9v2mx9vzhqh2ga4t6c9nj4ruemu6m6meffh62em5kujg0vqx6a2990tsqcxfxlucshyuehp96hr96k8k8yz48w393w9jpvxd4fz93mwm5asazjx792kvgpwvrfrz2zwhcnu4xrf9s96zkjyqkxfvpt45353yvyfpgrrupxcxvl9nalc6syunhn6g2x4sx5g47attxqxqedsryjh89yrdek23q4ag52hxdkfdvky3ka2j0pgte048jchcjng4ngszuc3587wymt9gwktsxyvgfs0zyn8cu2p7rqd23g4z0kl0wu87avh9fcvh9ep59asj0jxaj59vtyn8r44dh3y4nf3jws4pj80pg4sf4k4r5lqr8n9302ezz83u3d3c8frydzpgzr660jdt25r22sgvkqf0fl2ufj6yjje08g3xzqvy5w362sts06tnk335vs6xs66nn5edgfenmh2g5kwur8el22lak6w9x0r2h5dxel2wns5g0tqersgnezmvfj82qal9hwv7k4smzp4vpsr8mgfk4a4ufrnx20zn8ezrc4q6w4wvg99xxnszc9h8cpckr9url86zkcvykaxxjdsz2yjmk7z63nn9zhav225t65hpzuqaacrtlndy87z3dwnmn3zhujykp3eg9k0y3dda3wlknyc5zgs5qvd37ezz0t22jvq85ufk0atuvymjxxgxplamtnhraz5y4x33ffp660nmtmwhr9acqjzf7wa3vkjh2ly4khz489mwf33jeazg8vs8pv0yx5p8ccxw6spr9zxdx4w8pm9uxzhvpfykhz284sf460kzsccfvlumsufw6sks92334jrk6zfzf6nvkyzh7zfgs95wdwf94gd23m695xcj63jrxjycgjguxn2hgxn4t0ms5gs7pssy9raecp0xhcwgnyz6sz25kvyuma6c7n2gxgx5qdfwtvys7akfftjfpeyzcskfj025tsvhd7zy9w9yga4jrf6gy872xv5mhqds5n5j82v9cj24jftw6p32dypfycwxfpck54acw42rz9v7p9e6vquzj5umzkj5fjhcu9ky4vaujv6c66vxf6xndrfjlywm5247veenuqpm0kfa98fmu7zthcutr849k3ufjxsxtvjgyqn8e2p76xgxrq8yeedpnnkew3n6vuz9fzy8zavywe2wjx4qgrywdx3f94k2n7uz8lkuhghpjchma74xmztk34ljndjhvdj962v6z9ccf2jpd75c330fk8m0mtz5c454yt260yftpu0gnd7vy2fus4r0sjsewjzhvzvvkdw7suq2s5gweqteq9ehrarw504dtf0vq2qvf06ugnprdl9a2ggh0p0puee4durx7h7xeldn2j2f6fva48rscexgrcqzw2q9snx3vtx736chztj587kef4cpdwaxvujrpggs3hcfffl8k5fhnv7fg9deeypjzdjjcev2zmfcckdy243nueq23knv5zpj8llesancdxj9d6cjrket8qxep07xwrj4x383h35e00ynemz8n8f4jl4pxx72rtmjvxs9nldup42w9y8qka0xdzady4hyhs5nw2lvuc3zv83v4flxn54m96ecl3vuns9aj5vrv0cgjj07rwaeepyu4nqzmk6acmxeqsyjs04s";
      "stefan" = ["stefan-master-key" "frobenius"];
    };

    secrets = {
      "users/stefan/smbcredentials".recipients = ["stefan"];
      "users/stefan/atuin-key" = {
        owner = "stefan";
        recipients = ["stefan"];
      };
      "users/stefan/nix-access-tokens" = {
        owner = "stefan";
        recipients = ["stefan"];
      };
    };

    templates."stefan-nix.conf" = {
      owner = "stefan";
      mode = "0600";
      path = "${config.users.users.stefan.home}/.config/nix/nix.conf";
      content = ''
        access-tokens = ${config.security.nix-secrets.secrets."users/stefan/nix-access-tokens"}
      '';
    };
  };

  hjem = {
    specialArgs = {inherit self;};
    clobberByDefault = true;

    users.stefan = {
      enable = true;
      imports = [
        self.inputs.hjem-rum.hjemModules.default

        self.hjemModules.default
        self.hjemModules.catppuccin

        ./home
        (self.inputs.secrets + "/users/stefan")
      ];
    };
  };
}
