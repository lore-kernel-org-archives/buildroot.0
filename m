Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30D9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dPzl+GyA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nax4JsIW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A08AE60601;
	Sat, 26 Dec 2026 16:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3kp5EAZv5XSk; Sat, 26 Dec 2026 16:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7C93060631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303134;
	b=onGqezu5m1ifmjIDFl0z96Gil7YNB6bVpDhJrDvvXKCQ3i4St/H0Mq6gBA6a23FGbfb8
	 zwCzcszSdOqnnAtkDTdANfpuRexJu8VrUq3U8HSVrcGi3Vo1h04pxd1U4ByBt2PUSnLZW
	 KmQZoUYg2iQIj5AuJw1oSJRc1Cm4pCRn4OHwXNl/iyZTpIPk0FXIYK0VpHHnk0u40u0r1
	 CajMSL5+pwamCnRIy1+PIjmCsBMBc1eNDmmCc8MFuTJYNB9JYqdPusMGJMWYeQ6puwa0R
	 nENihgHw/54McZNTW1Dyph1grW5h80BAnqE8HAaTIlUwR1192QQx07Tu2hZGktEXa3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=b7A740zZXcgFV7IB4fVA870onXerUMdUxY+05pPWpD8=;
	b=gROYcAWBIQowbwN0/mooHkY5AWGQmJBc2Y5v2jjF7/jVATPd/do6XtWhjdDe4Aru3Jw3
	 vynKpAbNt0+blpd8c8FwCLUjtdZ22JQa3A/KU9yweMiEsqNdLMmy6UiZSDah2PoNQhVUX
	 HzOmbJtod6mn6mw0TQDQ6rajRkEY0WiCDAOQ0+H0o+CjUMTy09q53Ri4nBLfBtWye6kEP
	 unn8veKaD2kQpBB5AKHlJ1dQbvHegioSxlQnMTsM50IotMUvyojG3h5bFxOP7304RaHOG
	 fHAW7N1UnUJgg/VrMplXceROqihqfHkth1s+n9Y4oI9y5raasYJukziu9rwrgBQjlMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303134;
	bh=b7A740zZXcgFV7IB4fVA870onXerUMdUxY+05pPWpD8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dPzl+GyAg78tlqXe4H8NxvyCaFj5r8CXjeBiktdR8RV/DVNMgdMg1Veb6WvT0DqLl
	 lCm55xyQIOooZSoBuHla9cZzJwugIvpQeOA8zgSzIXMFzGR2UVe5bjjON+r7TAqh8o
	 fi179GNfCPXSGvVEXf0VFnztuXqvWkqSKnOykXJ4CH/VxcUfFt6pI/vd13lt0HrHxF
	 iNLKuXLKHJgpk97Zlii4pQGIVgaD2kejouPdui1w2EPFFYGP3SpRMmmLyIkDWiG40o
	 3/IhzS8faNWIc/cB+bewLkt3Iznw9sLdbTwFaWpNav00THrzNrOiB7Wn3GRNMnVet7
	 +jNqB13pnXNig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C93060631;
	Sat, 26 Dec 2026 16:38:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 95D3E22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9382B4009B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vj0TpEXro_u5 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 86A9740082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nax4JsIW
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86A9740082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:48 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so2592287f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303127; x=1798907927; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h1BVFB8KYFStY0WWOZDXE+OqBuOePZsJQeXrAJz187U=;
 b=nax4JsIW6DcfICvSptuS3AB8wFd7mJCX9Dt+953R/13yYJUnKpZ2pSt6XRAVzlx1ko
 GucKdcHDdiQtnq43RmtChq6kdZ+slmGsimo9XihL77G894+lZTvH82EhzgMuUUWBGUWa
 YLxEAmquv9GXuHwlQycC5Pa8+WYCEPVymZi0MGJIma6k9a+Pyjkv2wOnUnYoPfUE4MQp
 AGFSAkhs0WeGjqgyZgc8NV44bBRBDFHm0mpJnxGBKbw5lYOeF0l4liinKCFxpih8umSP
 umkwf2G1jmJUgIszXc3E9nrcIvKaFxpI2t9E5bq6AfOFL3yqFNUOtL7zAq/oHVAtml/c
 /Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303127; x=1798907927;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h1BVFB8KYFStY0WWOZDXE+OqBuOePZsJQeXrAJz187U=;
 b=zoWzhKnAOSelXbeipJIJfxE09kUmFpE7Taftm3ExU5S6t3C4IMhDihoyv+S7Ims3IR
 INVMiwapyRi6wW7nwowEUrcSf9lfBT3KWVOvjfiNrhby7jT9A9/7iOn4nbTVAqesdIcl
 7IPYgS4QXIAIbZlxSB6ofOP743/c9LYgqFD2Z1ecJN0Jgt3oTMrOKSPrbFaU2s2gIfPR
 ZmJK2XftENkwCwolIAQPI6hbWIkDzg7UdoUMvv4Y5Yqr92LcWHt6lk1um2WhL3i+1hlx
 hwmj/sy5hfTdzMv0Z7bH1btGEc8XYkUb5loUEJNGwHoRG6b5ujAyxN7uF0bcjmWMR61K
 uzGw==
X-Gm-Message-State: AB4q+uE3vM7ITTbHTmTdliS7EwFGMiAnN0emcPTQ64SOo+jInU+oVjw1
 h81weWfu8QbwHV6jfTya8vfnUlMYUBpFGTDLQqAkKTAP3MmeWuZpmBo1KgT176UM
X-Gm-Gg: AZFdTZeBHEhtjV5SWiSTd0GrxJ4w5e9JQJbL7FLi8xGtJgn5M9MwhROv/TQPLwVNvkC
 fMSHTVu/0yr2FHwT3XIgSdNCHL7LfCnY1b3T5JDW0xInRBNqk0TGTYsTDBdW0QIGN+7PAs8l8o7
 Ex+gXtrn6PjjodzQ0KIEVV5nmJB8G5orztkouQvU5DCvAXZ2utsWKLvsZsw2vRQ1X7DvkAjdews
 4Q7CgJFKrS1f8g/Kt0TKGxYLKPJB3ilFehOrdbAhJh1Kvop8bYrSzg2dR//BAtAO1V12dhoHR7O
 OTtYBPD5aSvqup5Cz/7qHjVPRyhjul1LoH1XNauvkEJoGDL1qRG+PfdHi5a3/STggK0p8SYgBwF
 eYHJSrjySEWfQeNA9y1SORWBJSrpg1T8E1f9xrHaYDPqFp2+NJRtDhQbBWazAf1JhnN9WwqBH9H
 GsImxnvYRBQoKipUvjNDlFEg4Dpxz8k9hnLot2V6eZiHLiThNw1x+GtLHoXoIAHX28Xt/rVKDyx
 PnhIiHX17PFGnvZeLPOQ76gjR/v9/7ttnvwq821uWpvqeH/PyVyPf6pMJfCyfoDqHGgCdN8yw75
 YwC9NeyxYz0FmGk3+EAgc2RRlmSy1idFbET1OZUmg5LDYJQkk33hokF7WxMkgm2PGMddF4SbdA=
 =
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id
 5b1f17b1804b1-4bdd2039fbcmr243193835e9.32.1798303127130; 
 Sat, 26 Dec 2026 08:38:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:46 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:23 +0100
Message-ID: <20261226163840.397707-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 02/19] system: add an option to set up Wi-Fi at
 boot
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
through DHCP. It can be used together with BR2_SYSTEM_DHCP.

It is only for BusyBox init and SysV init.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/ifupdown-scripts/ifupdown-scripts.mk | 15 +++++++++++++++
 system/Config.in                             | 19 +++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/package/ifupdown-scripts/ifupdown-scripts.mk b/package/ifupdown-scripts/ifupdown-scripts.mk
index d7d5244ffc..7ba853d6e7 100644
--- a/package/ifupdown-scripts/ifupdown-scripts.mk
+++ b/package/ifupdown-scripts/ifupdown-scripts.mk
@@ -40,6 +40,20 @@ define IFUPDOWN_SCRIPTS_DHCP_OPENRC
 endef
 endif
 
+IFUPDOWN_SCRIPTS_WIFI_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP_WIFI))
+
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
index 05095cd3f9..8de062e232 100644
--- a/system/Config.in
+++ b/system/Config.in
@@ -533,6 +533,25 @@ comment "automatic network configuration via DHCP needs ifupdown or busybox or n
 	depends on !(BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN || \
 		BR2_PACKAGE_SYSTEMD_NETWORKD || BR2_PACKAGE_NETIFRC)
 
+config BR2_SYSTEM_DHCP_WIFI
+	string "Wi-Fi interface to configure through DHCP"
+	default ""
+	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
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
+comment "automatic Wi-Fi configuration needs ifupdown scripts and wpa_supplicant"
+	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
+	depends on !BR2_PACKAGE_IFUPDOWN_SCRIPTS || !BR2_PACKAGE_WPA_SUPPLICANT
+
 endif # BR2_ROOTFS_SKELETON_DEFAULT
 
 config BR2_SYSTEM_DEFAULT_PATH
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
