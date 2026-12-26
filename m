Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEDF606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AbSNYtUw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4KDNEbf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8971960612;
	Sat, 26 Dec 2026 18:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7eDtnChyKlTA; Sat, 26 Dec 2026 18:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7A30E60653
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309424;
	b=kHvBNyTRFKerWbycpE99IVbU/UghEVPfzpMS1iACrc5PEHyDtH8sF2JVg5RwzusBSeeE
	 JBY8uogGkaZgSwYtnnOu/3M/sMZrKmf2XPoOjdyymfO5ZjyjJtIn2waCQbFtSQ8SX06LT
	 SkRhndLyd3t0uv1U96exv24HypUjRglC6qAV1f4rV4pwTlVvLtdTg+0sG9WAg9pxT8Zom
	 kR/2kXSh0tWYiFXUG//MoeDYAU6GUiSQZWo31lW2yIHAGjrEGpIGmBS6MrqKW60mYru7w
	 SK+RbX1tyfLleRF6YWn+bX37c9WdBQRXja+tqc5rgayqLGO24onQKDqzcV3i7Y7Zs3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aQgmIjZ/mx7nhLbjVBzesa+juOCKVa3788pB5wLI0uE=;
	b=DXkfy0B7OEeN48wa9sSOY+rUdBMN0S3tZ27oeuIJH/XbruT0iPvTBGormEofIsZOYENm
	 Av2wx4Wv0iuursMyyb0uOgqHt1iBA+4Ko3O2NqzePkkiqcbgGQ31LxSp2rxDn5jKii2Xl
	 ZGxHzfidxH4I+V0YIwCQ3mhf6Q6mE+SuqemOFfUic8TvLeXvDji0KT/wbrg8/TOvoVKYw
	 kq3K/0f64Fyh3t1FD/dYPZAJNIRTCRW7nxPz1eJHL/pzH40YmFGEX8Pf7RB/s9wnPEgiv
	 lSeSVX3qGovjugeD3JS0eDs0UuGoufDzbFsU3eO8edgJBYr9QqebkBQ2nQP44RBUUAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309424;
	bh=aQgmIjZ/mx7nhLbjVBzesa+juOCKVa3788pB5wLI0uE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=AbSNYtUw0u/wwTIxu+CGr/XPi//5t1OY+S1UT734MAMM+bNXE7fl7yvsP0Z8gstFJ
	 g/pjHEQ3cv30kA9NRtJwb2+Bbm7k8N6VY528eEBqURhRlgepx7wMe+M2qTY/zgCw1G
	 f3UF5mLOVJCE2FYKlxcACQKm4bpkrnKFS2PxnAingFuZUFh+Gzgl7xVfE2w9nYgg4m
	 H6xu3+dYhrgnes9ckIHWL+2CIjVuiqw7eGyC2c7OTxsaBby0bWg4POdBmZWMOXQlK5
	 yncMYhB5fbkhxcQjtZ49hBX6fcHS5doYBkGzbwWXk3AZgzgoUtArNKPPAeyapIEDNQ
	 hg/auqSHTF6zg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A30E60653;
	Sat, 26 Dec 2026 18:23:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DDBD222B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CF0E5405B7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SJ4qwULwdI2F for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A1F04405B4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H4KDNEbf
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A1F04405B4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:41 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso3057900f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309419; x=1798914219; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ph+3tDbUF4rl/0SzRRJXHGUbd8uwbMmAgNtuWKv464o=;
 b=H4KDNEbfpHcdtenXmNT3ZDXUAjYpgAEcZV/ZnTxzB8DahBJ9B76+3mQCo1Zw0vMdXl
 EC4Sg0/re0kRpAmROag/C12mO9qEMnXE0PaiFR9WQdRkwFGFluR40z4B3zoACZ5bIwky
 18kfVPn0de9+8RbXU/wPyQWJMYUIitNBD/e/uJheLfrV7+Y1cnMc/z4W6NrmQvbI12jA
 fogPL1ujy1BoNgDlFcO9RNSD+cjV9Hq1Ftif1yUFIvG6WC7xGFzmb5yRp4UvwC3C5SpC
 qaEB0hX9PjZwdDnOYa6M5AB4cI+aTm2bQE9bkgu9rFlPsm/SrbZ8eUGyEwxN4tElpj9R
 O7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309419; x=1798914219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ph+3tDbUF4rl/0SzRRJXHGUbd8uwbMmAgNtuWKv464o=;
 b=NYd0XKIN4TS0AU3yo/dG56lMrqAuNbNd5478oxcRbXEJoyHVOJquLp3/5WdETerR6/
 aHKmjhIWGrvbKirYSS1NEvCCSV+SphXS27NvuZ52Rnq9fb12Xyxhsu+CfVsZAO8wOoI5
 RwMzmeVoBOSB8yCnUzocbLM+NKud0Rc4/JagQ/9p7yz1+4cJDl+bKzX/iQIB/zkIiuFr
 kRnCW+nQY+XWlDJjuVrmiSTp59f3l1DSrYQaj/flCZukWamqEM+ROUEI5QOn39gsWs/E
 lGaNFmjLm8UhdW0bucQxIXY6I07OIxA7SedxXF/6lzYelaMApGK+w6Ih+GzfTMXfz8xF
 W/AA==
X-Gm-Message-State: AB4q+uF1uPjdokENOpR8GH/tRTsdAV0mdQOMjpyeDUVcO7deeN9rXYza
 TvHQ0NwEV+96N74p/vTtN3BbbJKsqGh8XTVbsLg80GGiEY/4M33Jq9V+yuDycBXk
X-Gm-Gg: AZFdTZegjox7NGTif1t/euADLnTmN56Tf3I+1uid9vR8K6s70CKJ4EL7FmhLzpepIcT
 urUfhZjj4qoLNvoH3ERoDIbA/uT6dpJkWrMjCPwinx/JgDPUymvtGT+VpvdsMMoRLmqI1UuJnwH
 e9uVCqmw8yQFR8QOufpMYo8Pyl3mgbyiU4UZufCFl97BxJH8FvTvt0mjTeAQBYXsxOmh2NTGUWv
 XhbHtL3eneSPutcJ9fyICPpNyc1I4SIOe08lmM7KE/5VZuNxfmYkcboGw+JfHsjt3D2uJMVJUrZ
 hy6keDZ0PZdV1Vtlis/J4YZP2qhEYr0FF9jseeuvhoI2UeWY5heZUdWcp0j1oIMKN4kTNZm1GUw
 lmV4C+mgMU8l5+7vmp+6GLf6wFizDK6sGhum6rDcyMX8LlvazPIOd3eWhWm6wJX+FAkKC4sSeSx
 EXouDpQeXwHTAVwP4dbKgrLDr6nh/yEE42f+F0MVRUc5lZAqwHWZcXWw+k24CBOiM9KIUwJLjcy
 xX2vi1wOFZoxXasLhlBE32oAlMGmkSfww50exVTMEQ6VofyZfNADSugkA6kb9eL5WarYLC9gwVZ
 X1rnaQ//jdTg1TE/5etBgYhMah19kGmrTOe/hnGgblRxYMGtNYEtro+KzugHyjdI0gKH3FJH
X-Received: by 2002:a05:6000:29d4:b0:4ec:278:9e1f with SMTP id
 ffacd0b85a97d-4f005e1266fmr15948718f8f.12.1798309419358; 
 Sat, 26 Dec 2026 10:23:39 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:15 +0100
Message-ID: <20261226182332.679010-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 02/19] system: add an option to set up Wi-Fi
 at boot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BR2_SYSTEM_DHCP configures a wired interface at boot. For Wi-Fi, every
board needs its own /etc/network/interfaces in an overlay, always with
the same content.

Add BR2_SYSTEM_DHCP_WIFI, which does the same for a Wi-Fi interface: it
waits for the interface, starts wpa_supplicant and gets the address
through DHCP. It can be used together with BR2_SYSTEM_DHCP. If both name
the same interface, only the Wi-Fi setup is used, as ifup refuses an
interface declared twice.

It is only for BusyBox init and SysV init.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- the option needs BusyBox or ifupdown [Giulio Benetti]
- when both DHCP options name the same interface, use only the Wi-Fi
  setup [Giulio Benetti]

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-3-angelo.compagnucci@gmail.com/

 package/ifupdown-scripts/ifupdown-scripts.mk | 17 +++++++++++++++-
 system/Config.in                             | 21 ++++++++++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/package/ifupdown-scripts/ifupdown-scripts.mk b/package/ifupdown-scripts/ifupdown-scripts.mk
index d7d5244ffc..6e681351d6 100644
--- a/package/ifupdown-scripts/ifupdown-scripts.mk
+++ b/package/ifupdown-scripts/ifupdown-scripts.mk
@@ -20,8 +20,10 @@ define IFUPDOWN_SCRIPTS_LOCALHOST
 endef
 
 IFUPDOWN_SCRIPTS_DHCP_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP))
+IFUPDOWN_SCRIPTS_WIFI_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP_WIFI))
 
-ifneq ($(IFUPDOWN_SCRIPTS_DHCP_IFACE),)
+# An interface can only be declared once: the Wi-Fi setup also does DHCP
+ifneq ($(filter-out $(IFUPDOWN_SCRIPTS_WIFI_IFACE),$(IFUPDOWN_SCRIPTS_DHCP_IFACE)),)
 define IFUPDOWN_SCRIPTS_DHCP
 	( \
 		echo ; \
@@ -40,6 +42,18 @@ define IFUPDOWN_SCRIPTS_DHCP_OPENRC
 endef
 endif
 
+ifneq ($(IFUPDOWN_SCRIPTS_WIFI_IFACE),)
+define IFUPDOWN_SCRIPTS_WIFI
+	( \
+		echo ; \
+		echo "auto $(IFUPDOWN_SCRIPTS_WIFI_IFACE)"; \
+		echo "iface $(IFUPDOWN_SCRIPTS_WIFI_IFACE) inet dhcp"; \
+		echo "  wait-delay 15"; \
+		echo "  wpa-conf /etc/wpa_supplicant.conf"; \
+	) >> $(TARGET_DIR)/etc/network/interfaces
+endef
+endif
+
 define IFUPDOWN_SCRIPTS_INSTALL_TARGET_CMDS
 	$(INSTALL) -m 0755 -D $(IFUPDOWN_SCRIPTS_PKGDIR)/nfs_check \
 		$(TARGET_DIR)/etc/network/nfs_check
@@ -58,6 +72,7 @@ define IFUPDOWN_SCRIPTS_INSTALL_INIT_SYSV
 	$(IFUPDOWN_SCRIPTS_PREAMBLE)
 	$(IFUPDOWN_SCRIPTS_LOCALHOST)
 	$(IFUPDOWN_SCRIPTS_DHCP)
+	$(IFUPDOWN_SCRIPTS_WIFI)
 endef
 
 # ifupdown-scripts can not be selected when systemd-networkd is
diff --git a/system/Config.in b/system/Config.in
index 05095cd3f9..6836fd3012 100644
--- a/system/Config.in
+++ b/system/Config.in
@@ -533,6 +533,27 @@ comment "automatic network configuration via DHCP needs ifupdown or busybox or n
 	depends on !(BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN || \
 		BR2_PACKAGE_SYSTEMD_NETWORKD || BR2_PACKAGE_NETIFRC)
 
+config BR2_SYSTEM_DHCP_WIFI
+	string "Wi-Fi interface to configure through DHCP"
+	default ""
+	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
+	depends on BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN
+	depends on BR2_PACKAGE_IFUPDOWN_SCRIPTS
+	depends on BR2_PACKAGE_WPA_SUPPLICANT
+	help
+	  Enter here the name of the Wi-Fi interface (E.G. wlan0) to
+	  automatically configure at bootup, with wpa_supplicant and
+	  DHCP.
+
+	  The networks are read from /etc/wpa_supplicant.conf.
+
+	  If left empty, no Wi-Fi interface is configured.
+
+comment "automatic Wi-Fi configuration needs ifupdown or busybox, ifupdown scripts and wpa_supplicant"
+	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
+	depends on !(BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN) || \
+		!BR2_PACKAGE_IFUPDOWN_SCRIPTS || !BR2_PACKAGE_WPA_SUPPLICANT
+
 endif # BR2_ROOTFS_SKELETON_DEFAULT
 
 config BR2_SYSTEM_DEFAULT_PATH
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
