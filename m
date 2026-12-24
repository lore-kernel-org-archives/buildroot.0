Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9EC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UX+SE7Mw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H9e+tkfv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E238F80E61;
	Thu, 24 Dec 2026 18:01:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CAjobXW7HGZC; Thu, 24 Dec 2026 18:01:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ECE9E80EBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135318;
	b=ounFwPlDbxb0JMhucSF3QjPhmx7AQybnkipgCDzydueEgxm5e0kOHodi/PZ/PUdpqIK7
	 x1xuVI87PGDa91x7DzLIVai2FzX88/JhOPdH9bVO1tYqeGUopCo6ieJUeeABG5A0QLHfe
	 f0dNua9FxmGhYVYSIlIs7zfCFBb6Rs5jTjEbiJqGfqDZK5SEW9Sk3eVqpC8ZRHjBYz2Ss
	 XNojhFh1wvogTFVpPStNcKUj7voCCSagTjy/hU5i1E9fGq3b4AjNFH6kfxmo5Ep/SlJ4R
	 uZhaYvnOqKC3gSpQeIFVX7f/C2QFn6b8q3Smx7bI2CwgPjzrPQcQGY49yBvtw9lYfBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MCeHMxLt51h5/POnpieCwJ9WGA+gYN7DM1HRpKnfxo0=;
	b=oqKjSBgGF53fNJf1C/P/d7ttjoy2nWruCv6V83CbHbarpZ5TL85MNoIOKVMWDDQS2vyQ
	 p+oVtmpB1k8HXSs10O6JX06AhKu5k3DWqebxIrWk54eHLHuEJgNhtmSqG5+9nBf4U3js1
	 yMog46d0iyCPktQh/BpQnEW/UoRA/opKd/JzxR0hDu74hvk9NXCg8mibd8H3kOIQMZvSX
	 iBkOlVdLK0knz9uT03Om/p4zPam59oFdJI4M/z3Zpk6iev3Ejx4jO767ICFoNl3Zkt2fc
	 FhG3RE/UgRQjFygI+cJBEBAF7fSfvMouj838ui64Vtoem29l9zCzP3etfESEBDgSCIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135318;
	bh=MCeHMxLt51h5/POnpieCwJ9WGA+gYN7DM1HRpKnfxo0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UX+SE7MwujDiN6t4z/Xv0nFuFzcZV0IXctoBvgj9MK1gnod4O5i2mdQ/jvwXbNdx+
	 Vz1aqhFEXQp3D/KbOznggBvaApPfpqPNgqo3hJJvu6PJw+RrVk/ZvIqE0OIsxNhbKo
	 p8gZpbZGpO3I5XODRJeBjTA2AJVc5Kj7L11MZ6Bin/3PA9+St6xzyXgLZXno7l6JmE
	 C+jSrb8Lwh0SglIUaOFhobxDby69B7JBfMqXbmoQKKhKRWMFI/i48FfDfjNkZAM519
	 mDddY3geNAaR0VfqQGSUgB5g2OJmbj0lAGlDyKIKyCJObcn0UETJeyluwp9bqbj46+
	 Mj//jKnG0LRcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECE9E80EBE;
	Thu, 24 Dec 2026 18:01:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99D9D2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 801AA407F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_n5BspJpsVa for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6098C4074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=H9e+tkfv
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6098C4074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8SxRf5bFTWRgn8TxBSXg; Thu, 24 Dec 2026 19:01:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135313; bh=Dxkf7/QOjXn0iZ7rl72Fjov5Dz2doOmdvI4tCAsshG4=;
 h=From:To:Subject:Date:MIME-Version;
 b=H9e+tkfvLNSNNoXkB3mScySc6k0/MQBmlJ/tVXSeCyI5wlT6JO7fn+77Kihv2W7/L
 k2jOXqPYcRZw7gmbsFBe/vbsPDlY0uRoyNCG7qxjWipUGQl8gHr4S+dYL/Z5hfVrFv
 d/B512vIRAJNafs3V9xoq71LntSsjt4iVdze21BBFzU1S2MiPjk/IkUxOUeQamhVoT
 aWZ0JUImqbydAweiEsM6Uhk1jSjU65jc3NHegY3k3wutWKXQ/SwJ0doVh9B5ZmACe8
 wH6SXg+u4dTtcgb0TktTEVepTurE6qAQiGA/9crkkpkaOk72zviBIuq/7fIJLHj9sQ
 bwXwdu+pblM5Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:57 +0100
Message-ID: <9e8036ee25677377cd08f135cc2f889a8bb06cf2.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBk4N4jrqZj1lbEcJpNL0R9B0Mr767VyGKIFRn5Cl+6e59LgdUB13sBPBDi9sZiIqYAEqGFjKZopE0pkBXG31+/yjVtRlm2EeAb5KWyrxhYQWt73brzL
 IASrMt4/ZfQ/EChRAwheOZV150+qDGFuYL/yRTA6ctnYx2FOj3jffFJ02Rb8EMLOh+R2Nqhw5JzMd/ckbCxnbwj2f/cTcdUhObhsZRttBiwCPXX85uCAZFeY
 k52/Ddpb037jkfVof1Y4YQ==
Subject: [Buildroot] [PATCH 09/11] package/xtables-addons: bump to version
 3.31 to fix the kernel build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux 6.8 enabled -Wmissing-prototypes by default. With CONFIG_WERROR,
the missing HX_memmem prototype breaks the build. Upstream removed the
unused compat_xtables module in 5043d8e81f0c. Version 3.31 also replaces
strncpy, removed in Linux 7.2.

Enable the string match to select TEXTSEARCH_BM, which ipp2p now
requires.

Fixes:
https://autobuild.buildroot.org/results/aa8bc17ccc5349f677248c074f430525c0a1c991

Fixes: 3ba99f0a5aa1 ("linux: bump latest version to 6.8")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/xtables-addons/xtables-addons.hash | 2 +-
 package/xtables-addons/xtables-addons.mk   | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/package/xtables-addons/xtables-addons.hash b/package/xtables-addons/xtables-addons.hash
index 7bdbbb8578..a77ac1a230 100644
--- a/package/xtables-addons/xtables-addons.hash
+++ b/package/xtables-addons/xtables-addons.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  3e823f71720519ced31c4c7d2bfaf7120d9c01c59a0843dfcbe93c95c64d81c1  xtables-addons-3.24.tar.xz
+sha256  e22efc25b7bbb3436d1b7cdc309b1857ea933f7e5c7d88fbe6951a1e3e582a80  xtables-addons-3.31.tar.zst
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  LICENSE
diff --git a/package/xtables-addons/xtables-addons.mk b/package/xtables-addons/xtables-addons.mk
index efd8bd98ce..af0e6e5abd 100644
--- a/package/xtables-addons/xtables-addons.mk
+++ b/package/xtables-addons/xtables-addons.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-XTABLES_ADDONS_VERSION = 3.24
-XTABLES_ADDONS_SOURCE = xtables-addons-$(XTABLES_ADDONS_VERSION).tar.xz
+XTABLES_ADDONS_VERSION = 3.31
+XTABLES_ADDONS_SOURCE = xtables-addons-$(XTABLES_ADDONS_VERSION).tar.zst
 XTABLES_ADDONS_SITE = https://inai.de/files/xtables-addons
 XTABLES_ADDONS_DEPENDENCIES = iptables linux host-pkgconf
 XTABLES_ADDONS_LICENSE = GPL-2.0+
@@ -34,6 +34,8 @@ XTABLES_ADDONS_POST_INSTALL_TARGET_HOOKS += XTABLES_ADDONS_REMOVE_GEOIP_HELPERS
 
 define XTABLES_ADDONS_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NETFILTER_ADVANCED)
+	# The ipp2p extension needs TEXTSEARCH_BM, selected by the string match.
+	$(call KCONFIG_ENABLE_OPT,CONFIG_NETFILTER_XT_MATCH_STRING)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NF_CONNTRACK)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NF_CONNTRACK_MARK)
 	$(call KCONFIG_ENABLE_OPT,CONFIG_NF_NAT)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
