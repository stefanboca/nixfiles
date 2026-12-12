{self, ...}: {
  imports = [
    # keep-sorted start
    ./desktop
    ./dev
    ./env.nix
    ./shell
    # keep-sorted end
  ];

  # security.nix-secrets = {
  #   enable = true;
  #   storage = self.inputs.secrets + "/users/stefan";
  #   recipientAliases = {
  #     master = "age1pq10xf4d9sx0qtdyutm8wg32pkttryswy7pjvelw3f9ar85tt902mv5klug5y90spcccz3rx0qhl9fkgf5rz8jqqsspz4v7ajzrg2wq6hfpkyu23vhuy28ssykxqhxx3pe8ja5tc66yv64kzh9z7e3ejw7yvmr5juz75yh96jsknwpz7jzmkplmdn7yca2r044sf7a6qkaqwut3v9mq2d8sa4zge8pkplj959yent6n7dttsvr73nwvum5jg2mfw8ggq8ykxju9p05j0x8y8nwer9herxgqs5x9f4rk8rmte49aszpcgu4h7vtteajkrefphqw9tjly5uxtzs4964syhmpn233v2sk9l36pvz34aanp668y5hgzqjq0r2drgvyxawxvlfgcyrjnsndvxy2vs9z2yymzz7ngg4mqqv43dyet8gnkv45cgwjfkrsgvdjr2jxgsvuaazm3fp8g8cs42a0y8zjdren03ww8gm74x9zr8gd3mqm86g455txtzq54w50jza983z6vj6c52de3awe3dy96cezsafww7q9ycxgv0pezj092nqk55jgjaycqc27vm7ty52u6g2thzv9x5pzprfgx997r2yzdctyk9rzfr9favtpzy3vkdz42p0m7vyag7p9lx4z9e87vfemaqx0wwq2lguypcysp3r5efgkqzkfp88z8mqu38u45phlgzemlcc40supsaj4hwcw28gmszjswzvqslw89qkzht65gr82vpwmu2zp2kutl4262dkdcmq3sn3rqgzp7xu32na9f9ys6d6genskgh0y8fyg0ucj32wdhux58zq7hgcs3wd0tck63g65zsxqewffhzw0vmjlykswdue2656l5wh7ae3fghtq47kr6znynyyf2ch9sslwy49dytjnh3yujsu65yd40wjm9wgs90tzvatvzp7h6gmx4dzm6j4n3a237tyamn2fpnarcrw290f53ycv8psthskwff626j3nw54773wnyk86442qznwgg00gcxqe342427s3pf2aznc42gk75ez0e7dj8shvmkaftf3stcg836szajemwjrpfrxu5vt9ls9zng2ags3aayuc29w7t2kc7weg4hd75zytr6gyvjwzv4cketjrggtxwms97anmfzqv49augymx6nj2uk5eqx9p8eatzt3jf5l4unxsag3cakj5rpgenvz0nh29tdxr466wdkry43pan24cltdnntwt2tq9y47rykfyus0kmxkhnrzjxq6mwh6d8534hn8pjxelvx3rfxempkwreglzc9das3xh48wwcawjf0qak3kp5xkdkg2009x7j4ujuea6zqnke8ztvgz6q7jgawmx235ph76hmfprsgmr05vhd4gydk0r836r90ad6psm3wxsv2cgutmnrm6qjr6dvfxr9uaelaecf4skvzdtp4rntzp0977rj3casrmc6r9wkv4ah89w88s738qcx3edqmzv3h2djslmlvkc8j7t35pgmhdqn5d77d3kug6hdpc4tnea9ld22e37txgptmyygzfppcr6tr656s48xkwha6ykgvejgcp6e8lfh4gf3kuj3tj56y325tcxxa7dh2ys3pguedvpr952tqncx58uys6u0j3zle3rsmqtw30ugntr9dr4azgt209q5m2flmgsry34v83x8yujk23k5ckc2vem6fzepf90v5t47myd8eqn9pwe97k8c39f3z40na2rdtfr7s9e55veggk4a8rpppjl52fs9c52tyxxyed30z9u74j57p9gynyuq3tdk5yvsglycxcfszqzeq2sq8wdg4yh33r2amz27t380efrze4d0vk6ug6q4sngk5ptfdg5x64rwd42m9zegcwylkn39pfnwuv27mzh345sdj4w24qmzeh0yrss64g3qmmljzmeehg8fz5lt2zjf";
  #     frobenius = "";
  #     all = ["master" "frobenius"];
  #   };
  #   defaultRecipients = ["all"];
  # };

  catppuccin = {
    misc.cursors = {
      enable = true;
      integrations = {
        gtk.enable = true;
        niri.enable = true;
      };
    };
    programs = {
      eza.enable = true;
      spicetify.enable = true;
    };
  };
}
