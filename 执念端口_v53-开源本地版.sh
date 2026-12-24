#TG@VALM_PL
set -u

E="$(printf '\033')"
R="${E}[0;31m"; G="${E}[0;32m"; Y="${E}[0;33m"; C="${E}[0;36m"; B="${E}[0;34m"; N="${E}[0m"
BX="${E}[38;5;45m"; WH="${E}[38;5;253m"; DM="${E}[38;5;240m"

o_() { printf "${G} ✓${N} %s\n" "$1"; }
i_() { printf "${C} ›${N} %s\n" "$1"; }
w_() { printf "${Y} !${N} %s\n" "$1"; }
e_() { printf "${R} ×${N} %s\n" "$1"; }
hr() { printf "${B}────────────────────────────────────────${N}\n"; }

banner() {
  printf "\n"
  printf "   ${BX}┃${N}\n"
  printf "   ${BX}┃${N}   ${WH}执念端口${N}   ${DM}ZJ PORTAL${N}\n"
  printf "   ${BX}┃${N}   ${DM}通道接入控制台${N}  ${DM}v53${N}\n"
  printf "   ${BX}┃${N}\n"
}

ZJ_CHAIN="ZJ53"
if [ -n "${CONF_DIR_OVERRIDE:-}" ]; then
  CONF_DIR="$CONF_DIR_OVERRIDE"
elif [ "$(id -u)" -eq 0 ] && [ -w /etc ]; then
  CONF_DIR="/etc/kit"
else
  for d in /data/local/tmp/.kit "${HOME:-}/.kit" /sdcard/.kit /storage/emulated/0/.kit "$(dirname "$0")/.kit" /tmp/.kit "$PWD/.kit"; do
    [ -n "$d" ] || continue
    case "$d" in /.kit) continue ;; esac
    if mkdir -p "$d" 2>/dev/null && [ -w "$d" ]; then CONF_DIR="$d"; break; fi
  done
fi
[ -n "${CONF_DIR:-}" ] || CONF_DIR="$PWD/.kit"
mkdir -p "$CONF_DIR/rs" 2>/dev/null
A="$CONF_DIR/rs/applied"
ROOT=0
[ "$(id -u)" -eq 0 ] && ROOT=1

emit_rules() {
  cat <<'ZJ_RULES_EOF'
allow:10001-dynamic-02.rm.qq.com
allow:10001-dynamic-02-02.rm.qq.com
allow:10001-dynamic-01-02.rm.qq.com
allow:pool.ntp.org
allow:cn.pool.ntp.org
allow:public1.alidns.com
allow:pdns.dnspod.cn
allow:www.pubyun.com
allow:checkipv4.dedyn.io
allow:dns.weixin.qq.com.cn
allow:lobby.rm.qq.com
allow:10001-wzrouter.rm.qq.com
allow:10001-warzone-01-02.rm.qq.com
allow:obus-cn.dc.heytapmobi.com
allow:obus-dc20123-cn.heytapmobi.com
allow:cloudconf-app-cn.heytapmobi.com
allow:cloudconf-kit-cn.heytapmobi.com
allow:down.rm.qq.com
allow:apisnd.heytapmobi.com
allow:mdp-appconf-cn.heytapdownload.com
allow:nebula-api-cn.heytapmobi.com
allow:gc-gamespace-cn.heytapmobi.com
allow:25dc0b8e8e8b56c1f86dda8a4a9a5710.dlied1.cdntips.net
allow:8a9b58b4b69fb4510c67ecabd6e43845.dlied1.cdntips.net
allow:50aced410404cf3be76ef6bb5c12d04e.dlied1.cdntips.net
allow:00e2a489844f84a27bc09c919dff051f.dlied1.cdntips.net
allow:0c0567c20b75e04734438ac5569ab00c.dlied1.cdntips.net
allow:61010f54478840eb38e5af7b8ca58a8d.dlied1.cdntips.net
allow:7556f0e09aa4e070344f211145ad1b49.dlied1.cdntips.net
allow:a2ce824e52b7430f705466ef1609fb6c.dlied1.cdntips.net
allow:breeno.apps.coloros.com
allow:conn-service-cn-04.allawntech.com
allow:conn-service-cn-05.allawntech.com
allow:f7a790c4681b4a22a4c44da4788660d6.dlied1.cdntips.net
allow:fb6d6ab5d4cf86bb86303d426a13485b.dlied1.cdntips.net
allow:isdk.heytapmobi.com
allow:obus-conf-cn.heytapmobi.com
allow:6c120cce8cce7a6720df53024ca8905a.dlied1.cdntips.net
allow:777d948ab2838bcca206fe4287c546fc.dlied1.cdntips.net
allow:cc846a40c7c3c0a2906204d744a1d8c3.dlied1.cdntips.net
allow:04a7895ceaf0d66b3d8f9ca025c715c2.dlied1.cdntips.net
allow:052563db45ba0a535f367d41f2edbf7b.dlied1.cdntips.net
allow:217cabd0b57b33dce58a77b708e65d1a.dlied1.cdntips.net
allow:3cda71921d090313a979ae9f819d4126.dlied1.cdntips.net
allow:43453edab883ecddb781f116c7193eea.dlied1.cdntips.net
allow:74f095d5c77a47bd13414cc60a90804c.dlied1.cdntips.net
allow:758edaff9871fa9c9900cc5f21799cf4.dlied1.cdntips.net
allow:79dce17fa770e1564ab22a9cbaa3e994.dlied1.cdntips.net
allow:7a19a5e496d3c9d758a9b1855d5c2ce7.dlied1.cdntips.net
allow:7a447c7c3cdaced3a445f217ee22fd75.dlied1.cdntips.net
allow:89bae38f66d79c0072aad554dba83c00.dlied1.cdntips.net
allow:9ccec86e5b02b73810edadab8521b836.dlied1.cdntips.net
allow:9fa751363a8327168ebceb2e267c0424.dlied1.cdntips.net
allow:9fb0af39d4241b05b87f12d5a450234d.dlied1.cdntips.net
allow:a9d4fe67f7a5f53c7928e92c1c571ba4.dlied1.cdntips.net
allow:f54001af9feff0df336015cf97b90dd2.dlied1.cdntips.net
allow:i.bot.heytapmobi.com
allow:sau-server-cn.allawntech.com
allow:smartcard.apps.coloros.com
allow:weather-server.allawntech.com
allow:1ef1d6ad2ad7f85e422eabdd845b827c.dlied1.cdntips.net
allow:23bc8a4a3dd9c9c0fe66515ae47271ec.dlied1.cdntips.net
allow:2f8d7e6fe0eac20e079abe451acdf831.dlied1.cdntips.net
allow:4440cdee0e1118a84c77dad18ed912b9.dlied1.cdntips.net
allow:5b8a9181a9446ce4f4cae324badca325.dlied1.cdntips.net
allow:7fd56d1073b228b82e512909bcf99642.dlied1.cdntips.net
allow:915804e90831cb92256295b7b059a953.dlied1.cdntips.net
allow:ac2931f252728523f4b209ce98c193d0.dlied1.cdntips.net
allow:ada47d0a04ed4ec866f5cd7c040ee24b.dlied1.cdntips.net
allow:b3f6d3828c598ed895b1ed2b4c183240.dlied1.cdntips.net
allow:bf86530fa56e6846216afb8b5e9b37bc.dlied1.cdntips.net
allow:c35170979d2ecda49d9a892eadc9b8f9.dlied1.cdntips.net
allow:cloudconfig-app-cn.heytapmobi.com
allow:cpc-setting-cn.oppomobile.com
allow:dc-dragate-cn.heytapmobi.com
allow:eff63a45078958d00219f28b7c0941b2.dlied1.cdntips.net
allow:fc359bf150d71d5fc359173952cf0d74.dlied1.cdntips.net
allow:htms.heytapmobi.com
allow:i-browser-cn.heytapmobi.com
allow:i.magazine.heytapmobi.com
allow:icosa-service-cn-01.allawntech.com
allow:obus-dc2020-cn.heytapmobi.com
allow:obus-dctech-cn.heytapmobi.com
allow:ocloud-api-cn.heytapmobi.com
allow:ocna-cloud-cn.heytapmobi.com
allow:titan.heytap.com
allow:dlied1.cdntips.net
allow:rm.qq.com
allow:heytapmobi.com
allow:coloros.com
allow:oppomobile.com
allow:allawntech.com
allow:heytapdownload.com
allow:heytap.com
allow:tqos.anticheatexpert.com
allow:sec.m.qq.com
allow:msdk.qq.com
allow:ptlogin2.qq.com
allow:down.qq.com
allow:cs.mainconn.gamesafe.qq.com
allow:ipv6.mainconn.gamesafe.qq.com
allow:codev.qq.com
allow:tmgp.codev.qq.com
allow:valorant.qq.com
allow:vanguard.qq.com
allow:game.qq.com
allow:cgi.game.qq.com
allow:kihan.qq.com
allow:naruto.qq.com
allow:hyrz.qq.com
allow:hyrz.qq.com.cn
allow:morefun.qq.com
allow:mf.qq.com
allow:tmgp.codev
allow:tencentgamesafe.com
allow:games.qq.com
ban:w.t3yanzheng.com
ban:down.anticheatexpert.com
ban:nj.cschannel.anticheatexpert.com
ban:receiver.tdm.qq.com
ban:ziyan-41883.tencent-ingame-report.qq.com
ban:aeventlog.beacon.qq.com
ban:h.trace.qq.com
ban:hc.tdm.qq.com
ban:rmonitor.qq.com
ban:android.crashsight.qq.com
ban:android.perfsight.qq.com
ban:access1.tpns.sh.tencent.com
ban:guid.tpns.sh.tencent.com
ban:cn.voice.gcloudcs.com
ban:thirdqq.qlogo.cn
ban:cloud.tgpa.qq.com
ban:down.pandora.qq.com
ban:thirdwx.qlogo.cn
ban:download.484908617-1-1.gcloudsvcs.com
ban:api.unipay.qq.com
ban:idcconfig.gcloudsdk.com
ban:public-gss.gcloud.gcloudsdk.com
ban:qosidc.gcloudsdk.com
ban:ace.gcloud.qq.com
ban:analytics.anticheatexpert.com
ban:anogs.qq.com
ban:anogs.tencent.com
ban:anticheat.qq.com
ban:anticheat.tencent.com
ban:anticheatexpert.com
ban:anticheatexpert.com.chnc.cloudcsp.com
ban:anticheatexpert.com.wsdvs.com
ban:api.anticheatexpert.com
ban:appgz.ibox.anticheatexpert.com
ban:appnj.ibox.anticheatexpert.com
ban:cdn.anticheatexpert.com
ban:collect.anticheatexpert.com
ban:court.anticheatexpert.com
ban:cs.anticheatexpert.com
ban:cschannel.anticheatexpert.com
ban:cschannel2.anticheatexpert.com
ban:data.anticheatexpert.com
ban:down.anticheatexpert.com.chnc.cloudcsp.com
ban:down.anticheatexpert.com.wsdvs.com
ban:down.tpbuilder.gamesafe.qq.com
ban:gamesafe.qq.com
ban:gamesafe.tencent.com
ban:heartbeat.anticheatexpert.com
ban:http-anti-exp.anticheatexpert.com
ban:http-anti.anticheatexpert.com
ban:ibox.anticheatexpert.com
ban:inner.downcloud.anticheatexpert.com
ban:log.anticheatexpert.com
ban:login.auth.anticheatexpert.com
ban:metrics.anticheatexpert.com
ban:ping.anticheatexpert.com
ban:report-anti.anticheatexpert.com
ban:report.anticheatexpert.com
ban:sdk.anticheatexpert.com
ban:sentry.anticheatexpert.com
ban:service.anticheatexpert.com
ban:stat.anticheatexpert.com
ban:t-gamesafe.qq.com
ban:tgpa.gcloud.qq.com
ban:tpbuilder.gamesafe.qq.com
ban:trace.anticheatexpert.com
ban:ucn-cn.uic.anticheatexpert.com
ban:wax.gamesafe.qq.com
ban:wx.gamesafe.qq.com
ban:report.gcloudsdk.com
ban:umengcloud.com
ban:umengcloud.net
ban:log.gcloudsdk.com
ban:cloudctrl.gcloud.qq.com
ban:skjh.qq.com
ban:tpns.gz2.tencent.com
ban:tpns.qq.com
ban:tpns.sh.tencent.com
ban:tpns.tencent.com
ban:download.1.782943329.tc.gcloudgbs.com
ban:download.1.122149298.tc.gcloudgbs.com
ban:download.1.921761824.tc.gcloudgbs.com
ban:download.1.736681645.tc.gcloudgbs.com
ban:download.1.10431.tc.gcloudgbs.com
ban:down.anticheatexpert.com.wsdvs.com.chnc.cloudcsp.com
ban:down.wefun.vip
ban:down1.payba.cn
ban:down.payba.cn
ban:www.story-train.com
ban:m.tijd.be
ban:wms211-kortv.akamaized.net
ban:sapi.dramaboxdb.com
ban:snap.licdn.com
ban:www.schaefer-shop.nl
ban:streamcraft-ap.akamaized.net
ban:login.larksuite.com
ban:login.movergames.com
ban:images-eds.xboxlive.com
ban:sf16-ttcdn-tos.ipstatp.com
ban:bschool.careers360.com
ban:dl.listdl.com
ban:a.jsrdn.com
ban:liveprodusphoenixeast.akamaized.net
ban:sport.optus.com.au
ban:believeoa.foxconn.com
ban:www.denso.co.th
ban:www.chgh.org.tw
ban:cms.tvapp.nexus
ban:hebehq.larksuite.com
ban:www.pmindia.gov.in
ban:kbsworld-ott.akamaized.net
ban:media-exp1.licdn.com
ban:www.bobo.com.br
ban:api.marscode.com
ban:xlog-va.tiktokv.com
ban:dhfsf.heytapimage.com
ban:www.aosom.it
ban:mgplus.mitagtenni.net
ban:www.cna.com
ban:searchguide.level3.com
ban:qh179ny8lsa.yosearkled.com
ban:www.iconplc.com
ban:mhr.ly.com
ban:www.ncs.com.cn
ban:star.nintendoswitch.cn.edgesuite.net.globalredir.akadns.net
ban:xlog.byteoversea.com
ban:www.r7.com
ban:static-akam.licdn.com
ban:www.gskill.com
ban:mon-va.byteoversea.com
ban:nj.payba.cn
ban:jsonatm.broker.tplay.qq.com
ban:dl.timedl.com
ban:dl.putdl.com
ban:ac.tcdn.qq.com
ban:security.tcdn.qq.com
ban:apse.safe.qq.com
ban:tac.qq.com
ban:tac.tencent.com
ban:acecloud.qq.com
ban:accloud.tencent.com
ban:rtac.qq.com
ban:rtdetect.qq.com
ban:delta.security.qq.com
ban:deltamobile.qq.com
ban:mdeltainfo.qq.com
ban:deltareport.qq.com
ban:deltaaction.qq.com
ban:log.deltaaction.qq.com
ban:update.deltaaction.qq.com
ban:log.tcdn.qq.com
ban:report.tcdn.qq.com
ban:monitortcdn.qq.com
ban:trace.tcdn.qq.com
ban:stat.tcdn.qq.com
ban:analytics.tcdn.qq.com
ban:android.bugly.qq.com
ban:ios.bugly.qq.com
ban:crash.qq.com
ban:cs.mbgame.anticheatexpert.com
ban:ipv6.mainconn.anticheatexpert.com
ban:bj.ac.qq.com
ban:sh.ac.qq.com
ban:gz.ac.qq.com
ban:sz.ac.qq.com
ban:report.gamesafe.qq.com
ban:upload.gamesafe.qq.com
ban:log.gamesafe.qq.com
ban:ano.gamesafe.qq.com
ban:dfh.gamesafe.qq.com
ban:tss.gamesafe.qq.com
ban:r2.gamesafe.qq.com
ban:r4.gamesafe.qq.com
ban:acekeeper.anticheatexpert.com
ban:autoprotect.anticheatexpert.com
ban:alert.light.anticheatexpert.com
ban:app.sgp.ibox.anticheatexpert.com
ban:sgp.ibox.anticheatexpert.com
ban:cfgsvrhk.gamesafe.anticheatexpert.com
ban:ctp.anticheatexpert.com
ban:pc.anticheatexpert.com
ban:tyf.cschannel.anticheatexpert.com
ban:ban.rm.qq.com
ban:punish.rm.qq.com
kw:report
kw:jubao
kw:accuse
kw:complain
kw:tribunal
kw:verdict
kw:punish
ZJ_RULES_EOF
}

rules_clear() {
  command -v iptables >/dev/null 2>&1 || return 1
  iptables -D OUTPUT -j "$ZJ_CHAIN" 2>/dev/null
  iptables -D INPUT -j "$ZJ_CHAIN" 2>/dev/null
  iptables -F "$ZJ_CHAIN" 2>/dev/null
  iptables -X "$ZJ_CHAIN" 2>/dev/null
  rm -f "$A" 2>/dev/null
  return 0
}

rules_apply() {
  local line n=0 m=0
  [ "$ROOT" = 1 ] || { e_ "非 root，跳过"; return 2; }
  command -v iptables >/dev/null 2>&1 || { e_ "本机没有 iptables"; return 2; }
  i_ "规则层同步（开通道自动拉取）"

  rules_clear >/dev/null 2>&1
  iptables -N "$ZJ_CHAIN" 2>/dev/null || iptables -F "$ZJ_CHAIN" 2>/dev/null

  while IFS= read -r line; do
    case "$line" in
      allow:*) iptables -A "$ZJ_CHAIN" -m string --string "${line#allow:}" --algo bm -j ACCEPT 2>/dev/null && n=$((n + 1)) ;;
      ban:*)   iptables -A "$ZJ_CHAIN" -m string --string "${line#ban:}" --algo bm -j DROP 2>/dev/null && m=$((m + 1)) ;;
    esac
  done <<ZJ_RULES_EOF
$(emit_rules)
ZJ_RULES_EOF

  iptables -C OUTPUT -j "$ZJ_CHAIN" 2>/dev/null || iptables -I OUTPUT 1 -j "$ZJ_CHAIN" 2>/dev/null
  printf 'core|%s|%s' "$n" "$m" > "$A" 2>/dev/null
  o_ "规则已挂载（核心档）"
}

rules_state() {
  if [ -s "$A" ]; then
    local m a b
    IFS='|' read -r m a b < "$A"
    printf "   ${C}规则${N}    ${G}核心档已生效${N}${DM}  %s 条${N}\n" "$((a + b))"
  else
    printf "   ${C}规则${N}    ${DM}未应用（开通道自动拉取）${N}\n"
  fi
}

menu() {
  local c
  while true; do
    echo
    printf "   ${C}通道控制${N}\n"
    rules_state
    hr
    printf "   ${C}[1]${N}  开启通道\n"
    printf "   ${C}[2]${N}  关闭通道\n"
    printf "   ${DM}[3]${N}  退出\n"
    hr
    printf "     ${C}›${N} "
    IFS= read -r c || { echo; exit 0; }
    case "$c" in
      1)        rules_apply ;;
      2)        rules_clear ;;
      3|q|Q)    echo; o_ "已退出"; exit 0 ;;
      *)        w_ "无效选项" ;;
    esac
  done
}

banner
printf "   ${DM}%s  ·  %s${N}\n" "$(uname -n 2>/dev/null || echo device)" "$(date '+%Y-%m-%d %H:%M')"

case "${1:-}" in
  1)        rules_apply ;;
  2)        rules_clear ;;
  3)        rules_state ;;
  *)        menu ;;
esac
#TG@VALM_PL