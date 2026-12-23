Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE866606A338
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VeU2mwHZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI6UfU+/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3E9280FAB;
	Wed, 23 Dec 2026 16:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6LGmpUfK3L9b; Wed, 23 Dec 2026 16:08:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA96580FB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798042104;
	b=EAi21CuyDtvcaog7kT01Wi6buhaELw9cIEK9BskMaeSd9KWDMXMSMpgp0Zv2x4j35Qnc
	 CJ5DnU3ltto17TLa4iml1C/VNUSjr1WshDNqYWNW1u/eu0caHGbqmJRkJIDCBHFctnp09
	 hlz+YCw/t2hc7oID4AI3KmC0y0RJHcnzKSkrCB1ZWd6zyQgRNrmkypJ9/GHocIaORtHy9
	 lfkjaeaLdKeL0+kJQyE3BNEmgcJLPaQ/2xmkmqbORzX8p+CP4yYMPeYmvk2+hu0jC41Wj
	 1msTHBnR3hMdjjlj654eyHjaXy92u5MhFU+m6YsnpTzidHv1TWlKq00OoRp/g/PNALw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QDbzqUqAjSgBpA6tZ+DYYVQdALfHZ6nECdGDSlUio7A=;
	b=jIdOhORujsLG9sJ5fkkVaKWuvhhkwkUlpN0XDCDtkn9jlAcfKfSZxnhBa9N5RH1P7gkp
	 0yJcCw0NCVQoUHZWgNUWtrtXwQOnX1Ozp0qFrgFbklbG1z5QIW6segHywrN/THipyl0ln
	 gv4dwevUPAk+pARODsPloK32/2R1K2Sj7FDu5Up1EzkvkbUD53IzDd7bKF/j3s+KMvkc4
	 UOTxupUtyCkeqHe6+7YZKaPV6JWTYFE4w8WfCetGrq5WBAZAMKYRPL18txQFz8Fes689P
	 rkDsKmeyFmUTv2QbaAJohXHuBRcuggDlAHRhyxxY3+f6wFDKtMJq6urYTHPeSYVVnnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EI6UfU+/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798042104;
	bh=QDbzqUqAjSgBpA6tZ+DYYVQdALfHZ6nECdGDSlUio7A=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VeU2mwHZdMOqffC6UFxO2850Mui5oR+Uyt13lB5x2+w07srW5ROTNCGzFncUEhkEc
	 rFx3JZSkwtwQ7HR70Fp16BH/6GrqFbqlLckhN8K5kO7Wal+9gBJ/j4umqOb5Wm2Esd
	 LjAKRVNlKUUp0ut5o+jKe994RQNLbAgaH/cc3VsP+h08v7VJK6Tvel0mV+dJYbRz3H
	 NVJAIJsnUZ51G+C7hanDoMo19HN+4kdXM/XCNG1f+NI6BjIVKr5l290q9LxKJ7Ae1X
	 GZUqB7CIkps8aeOtlqfix49TAPJcolqOgsmxR1hAQEMViVDBOV1qay4Hpnen9rYb/o
	 A84XetHMNHsGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA96580FB0;
	Wed, 23 Dec 2026 16:08:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B846D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:08:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E507D80FB0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:08:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QvLIyrtnoOYx for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 16:08:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC59D80FAB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EI6UfU+/
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC59D80FAB
 for <buildroot@busybox.net>; Wed, 23 Dec 2026 16:08:21 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so16322795e9.0
 for <buildroot@busybox.net>; Wed, 23 Dec 2026 08:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798042100; x=1798646900; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=03ejVeaWGh6ElPW3cLXaQ9aq2EGKaEGMGoXE7RSOy6w=;
 b=EI6UfU+/opVpPyV08KH+eQ5s4zy8YAbD3Ny1rk9VmY7TcjXM7TTeezGUDQGQrZg8vD
 wSX+udPKOsSg+nre+qFIDq1NA3/CZQAdbmWB8oGp9U5rNc2QzM+78uXi1DS/qwjM2yEc
 1a1mU/GKYnKON2wVIGg3GcOQhogsZYEMmGd7ujzpAc9OaDyEEtphn7TM2OF7m4juj4Zc
 KwEir0YampSMs5JYxoHqhZeWRKz7Wt6uYQcIV1x4k/k3XjIKq3vZiFkzOpaww1N0mszW
 Jz+tYlHlKKHWHPQ9G0zj0UvGyLok49YzY/qWLTPNyIBd0ftcvMGy39d3OVJ+0S0k5ntj
 /VSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798042100; x=1798646900;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=03ejVeaWGh6ElPW3cLXaQ9aq2EGKaEGMGoXE7RSOy6w=;
 b=uVAtVopFwKvspCIqocbZY2TFEiaPWXpac4OGeWYK/9oCNTl2tLOrPSwVqcIYtcFhan
 pfqyI6+Mi7HrcCyflXF7AY889zmklWnESwuyddYU335GW01A/PeITBIy3eDkgt0G7XDY
 c9Md47Gpt6BM9bBRq6lgzMtqrXqMKipQZyJ7str/H7V7L7kieuYTOsGYrl6bDE6y8kwN
 iLwme7401RE7YWYhsUlPQb5Gco+eIS0deAdEXb5mkrMnquDwmJnPKF10VihYx9bV3tQh
 pXMkaBY49OaE2Uq4vL+oht4ZrGvFGJEyfIGN98LO5nCVhaaTNxo0iS6GeOSJzJQ0C0gS
 /O2Q==
X-Gm-Message-State: AB4q+uEJ7WhNixgrNC1y2VUnpbnEMCp4D6ndqBV0P4+5Gh5u27WhP0X8
 bErF4xJyY2nJdlAkeRukO9gMf/gaQ+mcx0i1rKsXTWWj/iWtqcGH4u1kM33bFw==
X-Gm-Gg: AZFdTZcXrxJARudAy0XiTlraq5gooh+MQ2Yzhmo9L4HozZGsjuDAm6H01jNh0saYKKV
 KIvrZ5F/j7dV+wdjspUgPe49V/YMFRSqZPiAWc8GSnBcbwihaeHGq/6puqu4k6RpgnxC/43nwWN
 KTFoix5l6Fod9VC8roxts/zjDmmcx499REdV6AyK9RaBO2mEew7JsOteGe40YHe/jduBsgGfGjT
 uR5/pvfGPZ2uP2eorEAxZKO4FZy7pD2Wxa3XpkNxBKZdXRblWoyxAC7A3pga/YdXYCKHazElEY1
 9NI/90lnNITCDdKGXik6g+0+nGoG6OU3rd7aCN1XLbcc0Epo77BYao7VcvOGc8nHbn/KWfbOFRV
 eTnBOMhS+BCG9ABP15EzbY5o4rLavX/mPfT75Mi7wxdNvo49nLzegy7neIFS9s/vGq8HAF2vOQt
 ERzqM0fesQbzIIGa9/OxZKe+p4XUPWfuf0cLhyDmf9up+x4+AzKHLwcuaFXVGEqY4nHHmcYi16B
 1SiC4YZBbUD77ver39xoXzjl9qG10sEgbfy4fN3kzR+jx3OKvGqRklN1xymR3ilP2qXaUdMoHeV
 RZAR8ZcPOCt8nX7aoJTzzP17oVNL/9ussLYHEcXQPzdkZjIJlRcVh6KS+Sd4PSgOPvqkSSaMcLD
 apUpQ2+yLuWmPjksOP98pT3KuuqW5lg==
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr103726065e9.29.1798042099726; 
 Wed, 23 Dec 2026 08:08:19 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm346768155e9.15.2026.12.23.08.08.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:08:18 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad@gadz.org>,
 Francois Perrad <francois.perrad.86@gmail.com>
Date: Wed, 23 Dec 2026 17:08:14 +0100
Message-ID: <20261223160815.289562-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/lsb-release-minimal: new package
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francois Perrad <francois.perrad@gadz.org>

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/lsb-release-minimal/Config.in         |  7 ++++
 .../lsb-release-minimal.hash                  |  3 ++
 .../lsb-release-minimal.mk                    | 38 +++++++++++++++++++
 5 files changed, 50 insertions(+)
 create mode 100644 package/lsb-release-minimal/Config.in
 create mode 100644 package/lsb-release-minimal/lsb-release-minimal.hash
 create mode 100644 package/lsb-release-minimal/lsb-release-minimal.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 9462f8e5f..fd7307207 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1223,6 +1223,7 @@ F:	package/lua-inotify/
 F:	package/lpeg/
 F:	package/lpty/
 F:	package/lrandom/
+F:	package/lsb-release-minimal/
 F:	package/lsqlite3/
 F:	package/lua*
 F:	package/lynis/
diff --git a/package/Config.in b/package/Config.in
index 49659b007..ca90675df 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2782,6 +2782,7 @@ comment "Utilities"
 	source "package/lockfile-progs/Config.in"
 	source "package/logrotate/Config.in"
 	source "package/lowdown/Config.in"
+	source "package/lsb-release-minimal/Config.in"
 	source "package/minisign/Config.in"
 	source "package/neofetch/Config.in"
 	source "package/opendoas/Config.in"
diff --git a/package/lsb-release-minimal/Config.in b/package/lsb-release-minimal/Config.in
new file mode 100644
index 000000000..a0614cf72
--- /dev/null
+++ b/package/lsb-release-minimal/Config.in
@@ -0,0 +1,7 @@
+config BR2_PACKAGE_LSB_RELEASE_MINIMAL
+	bool "lsb-release-minimal"
+	select BR2_PACKAGE_BUSYBOX # runtime (cat, cut, tr, getopt)
+	help
+	  Minimal fake lsb-release that uses os-release.
+
+	  https://codeberg.org/gioele/lsb-release-minimal
diff --git a/package/lsb-release-minimal/lsb-release-minimal.hash b/package/lsb-release-minimal/lsb-release-minimal.hash
new file mode 100644
index 000000000..3ad1785b6
--- /dev/null
+++ b/package/lsb-release-minimal/lsb-release-minimal.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  87bdd39802a7c15753f5c5187f2901b6b9df4dd11721e3762ca4b1701a421c85  v12.1.tar.gz
+sha256  89080b681f36c46c868001c21ec4b7f355acb517ce33719e0189d00c13175a95  LICENSE.txt
diff --git a/package/lsb-release-minimal/lsb-release-minimal.mk b/package/lsb-release-minimal/lsb-release-minimal.mk
new file mode 100644
index 000000000..fdbd5facf
--- /dev/null
+++ b/package/lsb-release-minimal/lsb-release-minimal.mk
@@ -0,0 +1,38 @@
+################################################################################
+#
+# lsb-release-minimal
+#
+################################################################################
+
+LSB_RELEASE_MINIMAL_VERSION = 12.1
+LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
+LSB_RELEASE_MINIMAL_SITE = https://codeberg.org/gioele/lsb-release-minimal/archive
+LSB_RELEASE_MINIMAL_LICENSE = ISC
+LSB_RELEASE_MINIMAL_LICENSE_FILES = LICENSE.txt
+
+define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS
+	$(INSTALL) -m 0755 $(@D)/lsb_release \
+		$(TARGET_DIR)/usr/bin/lsb_release
+endef
+
+ifneq ($(BR2_PACKAGE_COREUTILS),y)
+define LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
+endef
+define LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
+endef
+define LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_TR)
+endef
+endif
+
+define LSB_RELEASE_MINIMAL_BUSYBOX_CONFIG_FIXUPS
+	$(LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS)
+	$(LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS)
+	$(LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_GETOPT)
+	$(call KCONFIG_ENABLE_OPT,CONFIG_FEATURE_GETOPT_LONG)
+endef
+
+$(eval $(generic-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
