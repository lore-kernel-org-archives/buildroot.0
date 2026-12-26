Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93184606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qrD2HExA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5hBBke7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7217780BFF;
	Sat, 26 Dec 2026 16:38:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fMctcarVvnrO; Sat, 26 Dec 2026 16:38:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8CD3E80C0D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303136;
	b=lxtRzr1KHUCk6QrUk3OvwvTPF8BDflsfXvIsfNkNersqzQq/z6cQcsuSSaDK/7YvOmz/
	 Mow0s5PALeXnp5vCpA80TPNwzFO45fU1gDwB6svOViM6c3V7F5ATNm/uOO1sC+ukORZAO
	 U9m/Bzbv+CZvDUo6ofYgxXLskxphfM7XP7A3kX2Hhfc8PTlfhDOsDU1YK8PeXOXkZQPyG
	 lEcBm74VzgLwaFdSlGV7f8H4qsTb5OWY6BogrUhEBQ5YxV9Qw1vm0snUZSy5fdWq+4TfA
	 ytKGJSh6TaOFA1JTEHNq2s7bDG2YE3xn/wi8DC7JgXprU7bjUg6fwCrDGUFt/4eZ1fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303136;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=u4VRerFvLOsgoxN2NIPGXUSxgv5detbQJArb44uYNg8=;
	b=nxDB8Qz6JJCZ1Yc3E9aW4mO+mOJY64fRK+2KLFyLnZVw1QbIwmLLzDbq4eqpXQDnTccF
	 0WNHiNbU2OsCD2LtivdJkDnzbWjtAR7XiJewceFjDjdI+z18Q+EMMCnpNzUxmYtgjPLPf
	 Wj9Vf7C4VfvgEqCO+gMUZxqiEy6kKIywR7x49FU6lLglBBnGc7wA2XZE77asY71wQYZQJ
	 URd7pIyhGpdSyJdeSIGD+pupbAWOLu0dv/WcTWXL3AD4PN93yizgPSlRMu+CdguQ94do9
	 OGJjeKQfKnr7lsiX8wr8XOk7zuBvz/CyIZfKcc+pPoCVNzG7nUtXy5cFq0mLb47NcwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303136;
	bh=u4VRerFvLOsgoxN2NIPGXUSxgv5detbQJArb44uYNg8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qrD2HExAq+EJnblSWkW3/Has6SEzr3VALAknkEdKNYwM1nRKjYIrmxWCHPjHQ59Q+
	 30IaoaW4S4AJ+xj/EXAP8F+E9nPrAT25YDRzPrpJOf1bYH4RYCjYsNI1QuU0hOpJ4U
	 w5Og+6lw8/oWZrR/MNWNLfZBcrTrAGIlwW2RiWSxWlfDoblkW25QeN2dpXybqk1u2U
	 7buqhZ1uauwVqd+P/pDOwKMUtOcX0zGMPGJgDz30u2b1/U7kNdFsVNxGYv6k5BgPnf
	 OwxIX0yQ84FififXnHTaAHfj5hfpp9bhZpbyU2V5Q6GOpXpzqLqRZ0UGfejrighTA/
	 ph4ySTC2TmUFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CD3E80C0D;
	Sat, 26 Dec 2026 16:38:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F44822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D2E04043A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CuaxpK4Yq6FM for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 832E540354
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=S5hBBke7
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 832E540354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:50 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so35033135e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303129; x=1798907929; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oJp+4sk/Fawyg8jQtk+PIathqngfb04Tn53/c3OpejM=;
 b=S5hBBke7go8DTjWlZp+FuAZAVfpB4xuahLemfIt/6O5MUgPUgsEnOHkjj8CDcyd65c
 fG6OzfJGBMUd7n7NL0U7nctM/6KH8xXkiG55ohC96Ivf4YQ8NMVqo4LR7rni2A/5WZ+R
 Sni2jMJXQc3x/qsOiiZoQ3P+beBlTzOIPSndW/7ZFsE9iv7yLkowGBvjRme/dRogLrpQ
 7dOpkFg/QYZkvOCNjzPGuDpZgCvSTqjABBVAaZ+9YmFOC+nXOSfu02YMveqP29QMtYPP
 DltgO5U+9D8o4pGFtHmU1PshrILwstniYcAEiqF6qSetOXRSBktGgIYR4R5H3HyOfwz5
 WhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303129; x=1798907929;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oJp+4sk/Fawyg8jQtk+PIathqngfb04Tn53/c3OpejM=;
 b=obyp0gPfugxCRiuBiDKcU5m5agIpIcNPgv7gEj4nfVKlmvfpvjRz2Hd7Qtkb2X7WWZ
 90GDXpAaGV1Dxxvm30Z0pqegs1fh+uwWN9JWLn970L1XN95oA86W1yHa4GU9EZXbYbVZ
 bUtaYFp0bi3mZBp6H9AJ3QTqKDqdijDyTEVRFeDSGbunisBmBgsB53SamFjC4hZM/gkC
 OJELC3lRS6ZOaFdu2id89OKWwwjt/80/yWfGJJA2jZXdm19WvbSS/4/fgNkisiQHN6a6
 PRZ/essYwq1KgTn6tFSCgrGHu37RRAOmznbW7Guvm1LD1aDweYUXCYgimZ6DIHGRBKAi
 sC5w==
X-Gm-Message-State: AB4q+uEIBjTqu9wRkz8ri4IcUe/zNOkInP3yMHbHy8NJbwrm4gBWfSx4
 CgR/b4kC05FpvM+ULMOOd6i+wHJ/f8fWvRryMxFgV/3foxIV1ermDyoP1H1XIzFi
X-Gm-Gg: AZFdTZfL8KCCdA4PAe5PHtcTAAIqZ0O5NB4xkeidY5uMXhI232MGW02kKwHrz5t8Tq/
 JR0zmbxrTnTRjq6LJk4tzuMfRCl1kk84jmAdeFtNsWQF/UnUidTcHyx/kNkJVQ692QcVn7AAN8V
 WI0nAnpsTR+p3fuYSjYZWExiZMD9m/jvpSE3SL8gvg4t/OXTEckQTDIoqjgsY3fl5OrjNGrL/PV
 v2R2yiouUe8QEMGG3UnAPod+v/7N9qxQ43gpQd5MGxlmI8BHkh639uvV7iHyl8WAgkou7JaVSXS
 Qr53RBUtxXdGEv8oydxMDxvm0KbbiIxLSOaD/kdmvXtaYW/0CxbGtRG+yG9nRVWN6309q5b5R8M
 YEt7lzPLGjEHFoei86WtxgPHAbyE0wI1j7VlZQR5zKamjZw5MmP5j6LP7gXQSli0xIgHe98sph8
 28tCogbO8OeQLvRXxg/ZvIy978ocx+p0g5W6KZ80tWOKczoAhTwt0DdIJrVTwI0v5ryDxLOVS9l
 5AuEIf50QjMEMgha3qz8WItdpzD+NROZ25l4QRvUvSLmko/Ej1fpETKgWzQpbsSPOzP/SqisBQA
 dI2PqgkSFXwjVRcr4mm/EAP0aBFK38jcTzaV55FMZlaAm553O4IuXvACWMw8pFHTVQ1PeP23
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id
 5b1f17b1804b1-4bdcf8916bfmr242933525e9.5.1798303128947; 
 Sat, 26 Dec 2026 08:38:48 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:48 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:24 +0100
Message-ID: <20261226163840.397707-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 03/19] docs/manual: document Wi-Fi support in
 defconfigs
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boards with Wi-Fi set it up in different ways: some connect at boot,
some have commands to type in the readme, some explain nothing.

Document one way to do it: BR2_SYSTEM_DHCP_WIFI starts Wi-Fi at boot, and
the user adds the network with wpa_cli.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot

 docs/manual/adding-board-support.adoc | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/docs/manual/adding-board-support.adoc b/docs/manual/adding-board-support.adoc
index 0f7d534603..16d27ee1e1 100644
--- a/docs/manual/adding-board-support.adoc
+++ b/docs/manual/adding-board-support.adoc
@@ -71,3 +71,44 @@ COPY ...
 The current version _YYYYMMDD.HHMM_ can be found in the +.gitlab-ci.yml+
 file at the top of the Buildroot source tree; all past versions are
 listed in the aforementioned registry as well.
+
+[[board-support-wifi]]
+=== Wi-Fi support
+
+All the _defconfigs_ of boards with Wi-Fi should set it up in the same way:
+
+* Enable +BR2_PACKAGE_WPA_SUPPLICANT+ and
+  +BR2_PACKAGE_WPA_SUPPLICANT_CLI+.
+
+* Set +BR2_SYSTEM_DHCP_WIFI+ to the name of the Wi-Fi interface, usually
+  +wlan0+. At boot, Buildroot waits up to 15 seconds for the interface to
+  appear, then starts +wpa_supplicant+ and the DHCP client.
+
+* If the Wi-Fi driver is a module, use _mdev_ or _eudev_ for the +/dev+
+  management, so that it is loaded at boot. _eudev_ renames +wlan0+, unless
+  the kernel command line has +net.ifnames=0+.
+
+* Do not add an +/etc/network/interfaces+ file, a +wpa_supplicant.conf+ file
+  nor other scripts to the root filesystem overlay. The default
+  +wpa_supplicant.conf+ file has no network, the user adds it on the board.
+
+* In the +readme.txt+ file of the board, point to this section.
+
+To connect the board to a network, run +wpa_cli+ on the board:
+
+----
+# wpa_cli -i wlan0
+> add_network
+0
+> set_network 0 ssid "YOURSSID"
+> set_network 0 psk "YOURPASSWD"
+> enable_network 0
+> save_config
+> quit
+----
+
+For an open network, use +set_network 0 key_mgmt NONE+ instead of the +psk+
+line. For a hidden network, also add +set_network 0 scan_ssid 1+.
+
+The network is saved in +/etc/wpa_supplicant.conf+, so the board connects to
+it at every boot. This needs a writable +/etc+.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
