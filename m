Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D69606A32C
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ReePZXQK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW6POh6N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23B41605F5;
	Sat, 26 Dec 2026 18:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kx2hXKjfIe1W; Sat, 26 Dec 2026 18:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2EF5060600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309421;
	b=mJL60xSNhGr3VEyzMiZXK7Coqu9nDqbzyMKEIcMJnm0Io5mhxCU1QG2HvwHXo+w+qcHU
	 xw5F/QvS5fZI4/wl3IHVuEbBiAZvUVXw7AzzTc79VsuY+U/Fpwvq0yeBpR9UNoYYGjCTw
	 L+9kbzzc5yGULLhAe6misKW3Tt7c5mQ6019eWOhKxTauDamYRo33S8hhFf1sQN0LYclZX
	 dJWaMtLi92ge1o75F9pbPr2I+wc/3zmxgDMaTjmsUEX/5EWkVO+fhk6nZmIjcNsSu1yJt
	 CgFiXBpQ7kiv3YmXv01XFXKWm+AMrfVTnNHhwdZ4WLQ8xkjxaeGbSMrS0svxPUsIMDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=woD+NWPkWjq/CtgVznHdunnHMNOB2cpSgrQrLHSVymc=;
	b=Stx+0k5vmPmbt4ODtzYHvwrfGGtiuI/hRck5Qk7DbzoSFg1HNs4tGeqnJhdjwx9jo1G5
	 K8mTBdKEYX1mKNYfOuG2IehetEyu5wMnH3qnZr+U2lh6Y0BdpTxHg9tUri5aMeIg1aXTl
	 t+r6AkSatEpJ+VOel5ijtajCtnNwiILsC7yRcmcsZGJgKykg/zG3L3r9pItovZBKcsEl4
	 wX+XKL5hVxax51jnb3BQgm7srULRicrwnYhgCAxg68qG5NH33tzYpwujAnah5CJvdfKs/
	 rP5JXPfTo2j+dVYwniSKcAVlWEVXAWwokQQCpUgVsRrVhlu7G4j50FeNk4z0VrusJzg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW6POh6N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309421;
	bh=woD+NWPkWjq/CtgVznHdunnHMNOB2cpSgrQrLHSVymc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ReePZXQK5Jk8PQilXUYCT2C+Czwhe9BL1/RMUP/Bur3Ef0Ct2+bphb969DrhI3ZU3
	 IjBFBGFlKs99kkLHGDK6MXzS1ac8eujfu4RxayKrNE35vt5dXh4o9ROnuSb+eHoQdZ
	 zpCvh8QR9VtrmkmdAhcO0g2BurPdv8tqLQs7Vw4fknt6QHfCjul/Uyu/cy05XvNKIR
	 QD5yoK+w8Ma0asAYRfhMM5W9ui05x+E5eLoO6IcudcnTu2homjFqpdX44bngzdeFB+
	 e6WzNEIDDcHgREvjLCPhYL7nc4y4oyhWZ1f7rxcE2DiDkJTG1jl06cIO0PQO/7BdGC
	 BnMyYeNo3G9Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2EF5060600;
	Sat, 26 Dec 2026 18:23:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 891322F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E5FA60600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rg7ZcFQCrkYB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6579D605F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IW6POh6N
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6579D605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:37 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso38724195e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309416; x=1798914216; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FhLE8L+nVZGsuiegOZaYTi4InM3BPbptA7O1+dyJZ30=;
 b=IW6POh6NH+BrYbE2bmO3wCPiE9AG/2XeAZ7yZe7xJe+dL/OdgHGp9k7H/vUPsEHYKN
 2U/9pzZo/dFA03NqdcS//JklApn46YMd7Bxo16BoLeqBhUtCL4dg7fQwbfFyi0EaLdJU
 uVVjFLpW7L/pIp4C4vDWva2Tg3HkCV5o9NFeZ6kKznpyBzFemWnYxB+1DLz/f+3qWP9d
 Xe3zO615vMg4YDKiSml8BfuXNudxgGhvHYkBrvLbKiLRnO3x5280pAZzTMTGdZVnpxj8
 YlxQBAipj/RtY0k/ZQazsKQhsV8cu4pzLUYq1omx9cQGRqjNWCJ63oqIPQXGTC0ljUHl
 kfDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309416; x=1798914216;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FhLE8L+nVZGsuiegOZaYTi4InM3BPbptA7O1+dyJZ30=;
 b=Ql3+nL5lhoaBG7sT0MIzMcpbCQ9SlIum2yZV7ANqtVvmN1+xDuDKx36j3kW6UQesNZ
 SBUf3+arFuY3All3RKbkq2MC/1l5zqBDvV6qv8UWpKZeu399VICCwMP/yKgg6AVmH72/
 Hb6pWKA8O0FmKEgppFnbKyP1HTY44xeFNgXK2WxvM9knoyoIPIED9a4WxQTnZKp/Te46
 9MSIp9I0AEjPdKQfPTy+w+y2f66RRyrT5YE7NLBLzBohiQtemv6fSwR+LiZSEhu0EejW
 6+f47j1K14oFoKulgMdaFSJtLzeZUi1n9WBYsa4snrHJqagYr/ebOe8TVEHw0eOyYKNE
 I6Wg==
X-Gm-Message-State: AB4q+uFEynZ9QI39BjoSi8Cva7+UhfBWLxotQRl+y528Z22957Gm/ym8
 2ejORQgHuY8A6nz0bzFL71hv0MpDb4OZHysyJGnquV8EYuuNRaMtyVGc0CioO653
X-Gm-Gg: AZFdTZeUiiCZjW+wFH914346iXEnLRziexdnMaGSS/wWCml8VO38tseCPvlh6nCSl7T
 /cTvvn72Tr83wA6t2WIfvQIGrTYnM19I6oJXzcJKlCWB/YfZaQYlmU97Nt74f0UIcn0gyBBfmle
 sztaUgYq+raTVcSaN+ilzMAWsOGWgcg571laVUfh+XZiLQ4TDCXvhi6553K6uNX64gaUOJXrK0G
 lys3APmiFhSpyPBUiClLY023In4Tku0tdqMbhI0l6mU7MSpVsgYn9l5/+0pKUZ8uRgtXNJ/LT+f
 Q4efhczRATQXU5Wz80XJGZ9ayVt1S9G3HODNXxdYRzLsvCFnTCi6fQGud3+YYD5oPkb9xhUzVdy
 S6iM0pnunnMOThFSYQ/pel2kRSpxm6LhhY2QCF8vX3E9q+c3vXciNDBE+U8scaR43S2uxaAWYUe
 tk0qka1moxZdY+n8xNISffpQTZrTy2AXOrSgNTt1sRy3or+B1xCcRbGORYmm5B9t2afXqBtx2LQ
 zO1QhglH04Zts4WbkFmxJWxSnf3bPOUia8d9MDbGZezv4AER4P2FVT+qmsSdD+BfU2PPed5Lk57
 WFcwbye6TRPkfkKZDqveFjmWktDIs4eJ08K6V8CVHTg/H8vn5wXrhK3WTZUejYhVVycM6dnn
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id
 5b1f17b1804b1-4bdcf8b9323mr258756775e9.6.1798309416004; 
 Sat, 26 Dec 2026 10:23:36 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:35 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:14 +0100
Message-ID: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 01/19] package/wpa_supplicant: let wpa_cli
 save the config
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

wpa_cli can add a network, but its save_config command fails, as
wpa_supplicant does not write its configuration file by default.

Set update_config=1 in the default file, so a board can use wpa_cli
without its own wpa_supplicant.conf.

The file can now hold a Wi-Fi password, and wpa_supplicant keeps its mode
when it saves it. Install it with mode 600, so only root can read it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- install wpa_supplicant.conf with mode 600 [Giulio Benetti]

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-2-angelo.compagnucci@gmail.com/

 package/wpa_supplicant/wpa_supplicant.conf | 1 +
 package/wpa_supplicant/wpa_supplicant.mk   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/wpa_supplicant/wpa_supplicant.conf b/package/wpa_supplicant/wpa_supplicant.conf
index 2272f04749..eecf0faf1a 100644
--- a/package/wpa_supplicant/wpa_supplicant.conf
+++ b/package/wpa_supplicant/wpa_supplicant.conf
@@ -1,2 +1,3 @@
 #ctrl_interface=/var/run/wpa_supplicant
+update_config=1
 ap_scan=1
diff --git a/package/wpa_supplicant/wpa_supplicant.mk b/package/wpa_supplicant/wpa_supplicant.mk
index 804e7be213..8f346ab2ff 100644
--- a/package/wpa_supplicant/wpa_supplicant.mk
+++ b/package/wpa_supplicant/wpa_supplicant.mk
@@ -283,7 +283,7 @@ endif
 define WPA_SUPPLICANT_INSTALL_TARGET_CMDS
 	$(INSTALL) -m 0755 -D $(@D)/$(WPA_SUPPLICANT_SUBDIR)/wpa_supplicant \
 		$(TARGET_DIR)/usr/sbin/wpa_supplicant
-	$(INSTALL) -m 644 -D package/wpa_supplicant/wpa_supplicant.conf \
+	$(INSTALL) -m 600 -D package/wpa_supplicant/wpa_supplicant.conf \
 		$(TARGET_DIR)/etc/wpa_supplicant.conf
 	$(WPA_SUPPLICANT_INSTALL_CLI)
 	$(WPA_SUPPLICANT_INSTALL_PASSPHRASE)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
