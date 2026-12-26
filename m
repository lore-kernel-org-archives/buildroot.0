Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA9C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ja3sF+z4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgeYrVm2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8712405B4;
	Sat, 26 Dec 2026 18:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id huvRFaGmsdYu; Sat, 26 Dec 2026 18:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CAFE6405B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309427;
	b=prhK1GGhgxqaD6n3QoHmX3LT+14XsOhwBXTFs6MNpwehT1jJK9BlJ6JrN4vHM02orRxn
	 MLyoq0J+R1efeA9YU441+224TzqA6b+QtcUonpU6KjcT9xKM6MFaj1cVaqOefNA1Ill+X
	 dJTdQigbxBu0lFLFRTekfDuki55VEVC/hI/Oe+JNDd23dc4pxWQQXM59sARak3IC64ett
	 kqBDMb/A0LoVzQ6+IwTBEMmZNo6cE8slSnWZcBVCy3d4Iy9ebPtghw12tz2slTlZalogH
	 LAwnup1caRAHlNe2hGzL9ehHXWIY1t8AqTgkH8CmVhwMmumETeXoZtAZK+8APvBv2jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3BI5y1l7e0t6AAT/N0VdSsoEoWQ0lEDXeo/yP5Nal+k=;
	b=d7ZEDMucXkrHwVRcCZbHESncy49wbjGrh1lDEVc+a99a2N+6xYmx+OvPdAqkHQXUJ/ez
	 cczFBi1bKUIEQPMWH8skMc/Eyjmb903UIMctohur5ogQhyjnRBUjBLJTxDx6RQFwrV05f
	 ZjNBeu3eMsastdf2aaBPsUWZQU4vEefPIXYyCBVK+vPBeqbyVhOo3ApWWwsx7bU8HcQdy
	 d/vTXGZAJIhWTEzDZL4CiQlX/O+uSN6l3s1pMZICT/ybqcst2w2bLSEW/tzwv6/erommO
	 sKTbqx/y9jIq9yByw0pkuLJgWWOVQwbmFB/Bgb7zgE4DyXxkfcoZz9ylkURXVXn17YA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LgeYrVm2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309427;
	bh=3BI5y1l7e0t6AAT/N0VdSsoEoWQ0lEDXeo/yP5Nal+k=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ja3sF+z4NQl62VVKxjZHgmvvjelHp18ZqN6qaISPhoM+M06Q2lmoBqSbKsl/mMENV
	 Zj04U/PBWfoxjdh2pPuE+ur95N4MQI4DkHY3eEAxU19YLfwDTYd1pLaF5LGbCXMXKn
	 jucIbuYCUbTq5kjFczYKDpK8a6tQ81onmBL9A5OKbQB2fZf2KIjj0WtXmLJHQaGIa5
	 7oGQF01I5tmBEXVoxZEH/Fmax5bHDGeydAHAn74T+A0O7//N+xEhXplOwCef+iLq2t
	 R79+9mO2Pt0k59IZ1HrFgWmyNOUSiicZ8TfX8Oz5gaXcI9YCte1YtfCPwl09HZ4An4
	 dmwzPPrKzu98w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CAFE6405B7;
	Sat, 26 Dec 2026 18:23:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 019CA2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DBA92405B7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0nrYefcVmvk for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9FD20405B4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LgeYrVm2
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FD20405B4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:44 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so2619729f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309422; x=1798914222; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h83HC/RadRnswZ58nKX73na0iKkeFjwcSadbg0zqT8Y=;
 b=LgeYrVm2lAuVv+e1C7DJJBXtEvbt3U8r4X2sM4Qm17lvfe3PlEfn6NSLALg1NT+OEW
 dl8x9HHQENSGv5R7j6ua24pjqh7CfzJZTkcWqirB0ZWnEjmPInftHgwnmHPYjPOBHXNw
 EDigWO3YQI2iJW/gjTUJpSCU0oU0ptKhiEezYTa25qqsu1AnAAuHCWDinBuC0GQKMQtT
 YdiUSZQYcxDW0bpM4N60CwmFofBxAEttOr53ixe/Km32BW8beGNh68/rsQ+oWa8IyCS2
 cIUD1VYF2B2YLnhqlMEQqxllVSce/wzqLRoPaac7Zo4uR6OhsCC4MiDnVZasKrw117gC
 UsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309422; x=1798914222;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h83HC/RadRnswZ58nKX73na0iKkeFjwcSadbg0zqT8Y=;
 b=B+HN4wRnJ8HqquoOaK3/Fy4segYG0m10lUd92ZnfrgyURSlbo2hsnVqC97aOXgEaQX
 Lkr1gPZcbwRTVU6DsI/9JhCeazBi3WXX0DXTfo7QWwToPGn8sSz/Z4ocojFiPylK2rpN
 VwCgL/cHSKlf6kPj0+mLkuhU1Xx1pTFHheRax+Njqkoz2NURYeDx/N+hQgK0uoUPgDYe
 NuB1xv1Tz/SNj50tvid8fZ+U87bMQz+R/3gIcWgcylXJzKd7XJzGut78m3WByvNz7Hju
 LAfaJUtOhZffKaUf8UeldhtlIzGjwAZpNOiNPGVjXEBQr1jhTbkQzatWLV2Vj6qXXsuw
 Ff1w==
X-Gm-Message-State: AB4q+uGgjwy1mG+R40MKWoNPDhZnAUvsv221IKtWsSDZeU38pjnmNANy
 KFxBhJKqxE5JyS7YDi2W6+jbdWSdwIkI/W5otGpOM5JziTiq4CdxXlGZxUdLmCoQ
X-Gm-Gg: AZFdTZfw5KiekNEuXOG5V6mecGJqcRmucgHy30qV2Jt8wtHMCBKLdiV1YTKYQ72XSTT
 OS7BNQko3UvuhRw0Q8oDc2nadNCLgKGkMKokZqid2zmc7c7F5efndcB92dAKQulQUxPLHVNJ6DS
 tX1RqkqVRMVVjtFn29wD9s8rgrKcdMGtDFykMucq1wk2FOBsLeWlKfcCmcd9CQrK+ZKXnJxnR5V
 9RqGTW6lyMX1+uTjcL4xPxArUmMJUOlnfiEjC+EXH0Ni9eb3rMvz/OzyFDIGxA4OwypHl/DIjm+
 0G5L/U1TbgVq/s2cT9UvlfMlcnNx8GB/9a6nvLNKTeBmcb3kKASyDo3NqNCHG3ouqfcaBDFQJk2
 1TUG0SX/WFuFUTrOHafMcSelxVEWxB+O/LC8OVLrQuvBDZ+FjHTzPlQ04IxZqooDfI4Finr0BQ5
 uIGY/YVLlIFsaiUlOneSpTKx6hOtEgKdpDmY1EbwNIsmk3o/rFg5aJenawAVWTbVVpTanAI5FIj
 odDuYbzv9BuORxVnk/xbORszUOeBCAzuc2vy0wt3rGCqUeqXuHPxbo1iuu/nWh40eD6cyKrzWqG
 3HTaWwNSOdQfz4wNpFBA9+hbYEo9/LSrw2u7rPndqJS8uKYKGp3hf4JH+LCirqGyLLWEYe1N
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id
 ffacd0b85a97d-4f13630f810mr25784148f8f.47.1798309422257; 
 Sat, 26 Dec 2026 10:23:42 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:41 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:16 +0100
Message-ID: <20261226182332.679010-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 03/19] docs/manual: document Wi-Fi support in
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
Changes v1 -> v2:
- fix the order: the DHCP client starts before wpa_supplicant
  [Giulio Benetti]
- say that the option needs BusyBox init or SysV init [Giulio Benetti]
- say where the network number comes from [Giulio Benetti]
- say that /etc must be kept across reboots [Giulio Benetti]

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-4-angelo.compagnucci@gmail.com/

 docs/manual/adding-board-support.adoc | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/docs/manual/adding-board-support.adoc b/docs/manual/adding-board-support.adoc
index 0f7d534603..6990e15681 100644
--- a/docs/manual/adding-board-support.adoc
+++ b/docs/manual/adding-board-support.adoc
@@ -71,3 +71,46 @@ COPY ...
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
+  +wlan0+. It needs BusyBox init or SysV init. At boot, the network
+  scripts wait up to 15 seconds for the interface to appear, then start the
+  DHCP client and +wpa_supplicant+.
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
+To connect the board to a network, run +wpa_cli+ on the board.
++add_network+ prints the number of the new network, here +0+:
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
+it at every boot. This needs a writable +/etc+ that is kept across reboots.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
