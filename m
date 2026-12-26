Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCCD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b+6ItOFH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSvvNHj4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49BD360867;
	Sat, 26 Dec 2026 18:24:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8NPjNc1shK2O; Sat, 26 Dec 2026 18:24:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 63F626062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309468;
	b=HdESL5kAU+yWjbj6ri71/VEkbWmqzdwbcOdZtKEnq1fiIwbaCvamO5Hlm9jvudIgpvzm
	 HGfF4ijz76iZ9QPjz2vvD6iKyA4sNCAYFw4bNTJOuMH094rQfqjchLP9iWrVJFPEqF62h
	 H9xJh4Ncjio1jLK6w8sUxXYcJEbqkzZrvVEDAOVsynLGfv9Kw1BMeZMPD6a2catyenDem
	 18r180bUbjq/FBNpxKjogL4sSvpMt8qIGRBCNiJgsQL2JlIHEDt/VUmsnqJ0pqy5TF9eP
	 4pUdrAfzdxdEgWl7Vg2i+/WZZc/0LXvcuwOUcR4xrkB3HdCjacSnx4THnCxKNuvdFLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=31nz53gaS53gxroPAFtMrxEkP8VcU4fAR5QF02VvAEc=;
	b=BSnys5Crf5+oerjoKJ2Zm0Sx94q301m2GeD8pxBOKTW80VuONEVSAkhuzcPJt6iJ1Q2l
	 lmIGH576VUzUPTn0TR7YL/MB/HAKhXjjkuk1K+smu5zmjdLZnjKaKKFAFZsao4YDK0QVT
	 Lbei+wSe8AfCmUPKtzkYVFRoYdHIUxutORv8QIE77/Ab7qkicsyDSJ3R0/wwiag6wmWSt
	 eySG7C3TvK64jS2lJ0SjaOxiz/ybZ45FdHlGwk/oo5seGUDOANKc+paFI71MKSqYpeWbf
	 ediKl+yxTLj1sFgJWxi2n+K3PXqf2HjIuUdd+fGlipBUoG1uGs9HwmEsVe3PNl7mexw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309468;
	bh=31nz53gaS53gxroPAFtMrxEkP8VcU4fAR5QF02VvAEc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=b+6ItOFHzALB2NGl64lulmuubk/BV55AydDfAaMsRSCgeGPUWHacYMYOrwqKiiizU
	 7/vrpMWRGFZtKBPMz8QTLEWewnLFiObiPAzas7a0eZ3MH8/X0iIwz9jHunJG2YAFe4
	 fyyOUOqaPH1Zfnerf2LkKjG1WD4aRLqLmgkoEJ0wmNHUSE+SaN00pEmSp6BLKDcL4E
	 iyDoLNCJcHC555ZTJ7Hr+Ah0LKUiWfhZJxlT/UjVwkNlXVWcwWuj6fZs8ScpC29MXX
	 BGCAO28Xs4cVwUB/FjMFLX5G4/hAkDw9ujt61AnDRf0fLgyJ8ODubDFrIK5Rgw2kQu
	 ygCdh10PW/oKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63F626062A;
	Sat, 26 Dec 2026 18:24:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AF13922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A09C1400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i2V9mQEzIgMq for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 99D294004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wSvvNHj4
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 99D294004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:24 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so38826015e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309462; x=1798914262; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NgmRWAbpcKUB6ucUin1RrJHlWQQlahASdE1X761Sz8A=;
 b=wSvvNHj4wzQ7prz4aou68lEWKFU6MJOBRQO5L142R8v9K0sdEFgYX0l7z64XlGFk0/
 gqbsmJRSq627bkEuTq2yD0MQZa9zqtYHljAe5W3WCPIyMPuo0vh/BQRVYH4oxEw+2taK
 ucS7R+QqChs0JwzY+aCmEbpw/luJWbb6n3v9eqamA3fUWSW+8jJDug/Zj4jH405YL18e
 +nreD0cpSkhy5pFfGstMXH4lVAhFlyGkdVtakF/8ZNfPkOjLUqE0SEnsKrz5DkeOPkvS
 Tx2bpDktX+oFe00G5yAc7XxUlsXoWcuZiibBmk5pVSzoLR0GzUUkJHNb6U3Cfdnz95/P
 HV+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309462; x=1798914262;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NgmRWAbpcKUB6ucUin1RrJHlWQQlahASdE1X761Sz8A=;
 b=ZGrA2NHIon6FlHuRQ1Thv+GX3b3gnng5ulgJ6LA//nNRClY5yzQ0K7DPNy6Bp0UPwv
 lZ+P9bvoDla3HRKTSVv4/JPVyIHIS+/58SHF5DER1y1RGyBOOZT1RMcF9IBQhKsUgFKu
 ISo/SJa8QI72K8BZmSSO8/70C4KiCN7khUdQvA5MjhEYHrqCqExH3UIJgF8rhrAwFr3j
 k9B8kDgtassFmw2ZiwlaCTe+homDHwbqjuU+Wxf1IEkjFWPbEVwMr35CL/ZR0VB97ukE
 m/9NNJyCrDGDsvkLR0VwfTeZQHJv1LaAmVx0o91p/C7ccVnh/cyF/hTso3O3rZB6ujFd
 HK/Q==
X-Gm-Message-State: AB4q+uEQGYEC4YHNPdnoXyj3Zbs0bVPwkObm5xBPDTN3EWnfqW6qc7Ms
 zp9p6n/oRXnnk3ITvRBAaSmhVXItWyVcXCo8Ko7sz1pZuRd+i1xZj3bHK4K/1sIN
X-Gm-Gg: AZFdTZe9qlmlMA0+6RfbzNwRdjIw1nH7XnwGp9lkbf92/Ra1npiYtA3TVrHMAH8NS+j
 +y7q2Hs769OkL9rES8j0fkdpq+ONxcfcVB5nb+NOhTo25WOkzoADVR3toMtahAuUPyDkpHk6/pH
 0wA8U/p/EgNJRKdvK5xNKf0SSbtq9NJ0AJIGf2d7pYecUbR0II+n0MYU9OTnLst+MR4cWzPokRi
 F0dFG/m7NZMO5eRmr1UV9l5OPzZT/tmKpPTQ8PeAw9LgbktFaI+koSxBi/Cx8Ry/L8aLWMvZ1Ty
 p9mVYoN6dXWqRiukyMKwpnN2BzIWeyD2iR8ETXchEdR61801/UCLkOvRfJuRHDEm7plv5D4ilMg
 SLYUPzF1w95opddXaLh1/ISXMiYHKCPByzgXzps6qk0jJl2zVbwy4tL/Tmfhp5jT91cpx5rDdSe
 BCC2pUvqYT141S1g/LQ1xtVAf/DST8NWDx5wvzYiYe276PT9FQiMT4G/gKYB+yLQxTBjBrapNd4
 IjdqscetSTYCeuils95uXvSSd56rrrFwkot2s/xk6qbzhnkHlmV9b38Mcbj+nMiNlZgeqVXQnBj
 oD0/X4qyO4XBREer8gtHQrRD3h0BYXrCmMRpXLJVQ2Kr7fdcn+mpyncBs8TyLDwCnhiozTrp
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id
 5b1f17b1804b1-4bdcf80d0d7mr251681485e9.0.1798309462450; 
 Sat, 26 Dec 2026 10:24:22 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:22 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:32 +0100
Message-ID: <20261226182332.679010-19-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 19/19] configs/linksprite_pcduino: document
 Wi-Fi setup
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

Only one flavor of the board has Wi-Fi, so do not start it at boot: the
others would wait for wlan0.

Explain in the readme how to enable the common Wi-Fi setup.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- add the Reviewed-by tag

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-20-angelo.compagnucci@gmail.com/

 board/linksprite/pcduino/readme.txt | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/board/linksprite/pcduino/readme.txt b/board/linksprite/pcduino/readme.txt
index 08f380fbcb..86af2b297b 100644
--- a/board/linksprite/pcduino/readme.txt
+++ b/board/linksprite/pcduino/readme.txt
@@ -40,3 +40,16 @@ How to boot new image
 
 Insert SD card and reset the board. By default pcDuino board
 boots from SD card.
+
+Wi-Fi
+=====
+
+Only the pcDuino-Lite-WiFi has Wi-Fi, so it is not enabled by default. To
+enable it, set this in the configuration before the build:
+
+  BR2_SYSTEM_DHCP_WIFI="wlan0"
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
