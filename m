Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49637606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UgaxJSXT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2985980BAA;
	Wed, 30 Dec 2026 21:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tSKh8VSM2C-P; Wed, 30 Dec 2026 21:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4EB5580BF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667914;
	b=mT7w/hdV+BlqfhVOnwLLW8opbObXK9GYruAmcM9QAChvQZjEs+nd8hzjMBmRb/2RGJvk
	 Au2LcPQHMoZef7oHzs3fW4ZMqhDFniRj3/ZzbP8Vd21XevAl7Xjhzfk/qbKUqVqYHCodU
	 YnKB2rB/+Ej0EgGz3v/Pz1odqv9tF8hcz02QlvC4kLRdqpG0LpxqKfrDa5P5YuJliz9H1
	 C7hceSPYrR9snjxBv7/US4Sa3doz/gLcgbMZ4P40YhubM7V8hHFwsaLD0BVNiCKEUAB01
	 z4jNxORrfF45QvN6eF0cRfoTVghXT8UymP9IWq9qAaysPkdRJxAPxGEjiPSc6zfseJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IleJyBoE3ChUAEbODJYKOrfhVUDsovGD8ezQjVWpRpg=;
	b=A4AV9V2HYnKyqU8pcjGkBLj/SS2b7wkL3RD0cGK0VOJpC1DnJqVd9lirrJyJCGsi/k6b
	 ZKcHo1B5gY49OHBwq/NCR1inN9+DhR7SinyFIB0scXp8nljU7Ao2ji8WRCA6M5ZfVtQI0
	 aqOydV2kB2TcdgUl84v0Kl/8NuhoIniZKVLJgfDhJNUI7PmF5SfQA4Ife6/HKX5lVk9Yq
	 nONAVXRDxnEP/uxu5prXNg92lq2gsyAnoX3DUeR6MvcDhXLJMvP56mdg0/NgHz8qnYRtQ
	 XiWQ+C3VTaAcFkoA+yxrtNI7yFHm1AJF6qR3hT4cKw7/FG3KqfOIGU98/tPOSF9qC2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667914;
	bh=IleJyBoE3ChUAEbODJYKOrfhVUDsovGD8ezQjVWpRpg=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=UgaxJSXTkSoiSJr5EF+eFxWvddwDBKR0XBU4n24nKSfsabL7wLA62ntSgKYwW8knU
	 ZFWO4nwETRy5Yjmd+EYlxCDQKrhvhH1YbGVoglibFiaMdERlSs5YKnH0f5NgUB9BYz
	 KtYgWbNIaLt3+oI8CmzHRfxvIjCGR06pUiNeNtHYXFPsjaC/KDpFkbzckEcYktDHwP
	 BIzQu/eqsLp9fHlTslCSEUNrjK/1GiEhmujv2XCp7mXmVKWTHqWzO4qCQszLFoZlBx
	 clPlJ9zHt4r14XmRTm6GbJGIg5UE5crZYEIUx6KDYSMAr7xj3CqP6A4OBOzNpbVpHy
	 90k4es1tE1bPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EB5580BF3;
	Wed, 30 Dec 2026 21:58:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EBD01A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 32A2F80BAE
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fczS0s5txaPq for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5955380CAB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::464; helo=mail-pf1-x464.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pf1-x464.google.com (mail-pf1-x464.google.com
 [IPv6:2607:f8b0:4864:20::464])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5955380CAB
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:27 +0000 (UTC)
Received: by mail-pf1-x464.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so5319704b3a.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667907; x=1799272707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WICmA9w4/lkTLZnG1b/SJR5DgPakJ8FmH5yxw+WNFxo=;
 b=sMNcx+E+2b+Ws5mC9EGYhPHIgnWQu84enG0iILWvCTvhgonaiiFrV/EfVsAg2icoPV
 xNrTwkcZbZztPipXWU/E27VbzJeYT9pwMD51o3kb/AGRnH391f9AyF5JjgZnhCbxSSJW
 yTBNoFbAcfOkoA4mvA2RThd+p/OSkPJqHxy+5vm6aNsDuTeYDJptXEQgp0gDefd/XgjB
 6/mmaCh1K/SY2Ajwrr7AzP0BtRX9vRO8yxPlYmC0ZJIGjB6SQs0n9ppYnLBARcZqE4Xw
 l/Dk981f1yy+4rP9qD9OlZTkHzIO270j9B+kW6hqpCqy0S2IhL2ra/k4P0Q4eoAZFNac
 wfig==
X-Gm-Message-State: AB4q+uFiraroLdVXrlUHqqRHqCcBmlqnOXD+ihY0CzudcWEfDtfkGyoX
 EV/UsJIGws6KteEz6d6/YhS5fHphflTA66fobR95Z9UfGeacuT8pBjp42vIUr9CCpmQnVAiJJFo
 v/Gy53ofcqvOVlGnYh5MOsWJuPb7Y/aP9BVl9zrB7Zu4sWKXFs+7wU72HWUK4OS4DoJNDARAE41
 GIK2drDZ4ICP6loMHy6YMn3odV9zx3dajkeAZTT3NFf0T0NpX+L2CWYDNNzX3Xs9joQkcVxdpX2
 /ojzhPTyWL9GzwaGg==
X-Gm-Gg: AZFdTZfyMGxqDvk0Ve3n7Gb63kn/PmVHuMcpMjyIND4zvT5BDUcvCyy9wsqmb67tgSr
 eOZA30gwwe1LT6rO4GV0BRSxJSUL0jh2XNZrf6UJgtMbj6fw7ztOIy6MJSf+ouGyHumbfdhPW0P
 BoJ7RAa481Lx0Z4HcT1KPnVqc7VwgzIGrQneAHSlQ5qI9ykL1vTMHrZDaGRMt6AZwDEMFFw1MQU
 SO9prOxyCZbfdMY5dD0C6ll6Alx+mZpj8Zv2E1iYSwRRHcdb5OMvaSTreCW6JvkLpCWXT3bb8za
 Tm0rRSkHXX4rIHNh1jaIFKmHm5flpC687sk4XMJPhSvm/Im1xMjeHIpBm3KMdRIK3wiGkevzSO6
 F5shRK34gFQ/1Mfn3o+tvSkZqOOmxjzDFk0RMKA5MfSRmFu+JSstVHgIjGqJ7L/nj/vb4/3OnHT
 nWXFqOOQ6KWic5s1K5J3/i5S9Ms4aXlIlxQUg4dv2VlaGQKI2N
X-Received: by 2002:a17:90b:17ca:b0:3bc:adaf:99e3 with SMTP id
 98e67ed59e1d1-3bcadafa278mr5400779a91.60.1798667907262; 
 Wed, 30 Dec 2026 13:58:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9b6ffc46fsm24836461a91.1.2026.12.30.13.58.25
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1d46385cbf3so11873953c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:25 -0800 (PST)
X-Received: by 2002:a05:701b:221a:b0:1c5:d0d1:4e0e with SMTP id
 a92af1059eb24-1c9b96d1e74mr24095674c88.32.1798667904717; 
 Wed, 30 Dec 2026 13:58:24 -0800 (PST)
X-Received: by 2002:a05:701b:221a:b0:1c5:d0d1:4e0e with SMTP id
 a92af1059eb24-1c9b96d1e74mr24095627c88.32.1798667903854; 
 Wed, 30 Dec 2026 13:58:23 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm100239775c88.13.2026.12.30.13.58.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:23 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:06 -0800
Message-ID: <20261230215713.2274237-19-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 18/25] package/{ffmpeg,
 libvpx}: use $(@D) instead of $(pkg_SRCDIR) when possible
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Gary Bisson <bisson.gary@gmail.com>, Romain Naour <romain.naour@gmail.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>

$(@D) points to the package build directory, i.e
$(O)/build/<name>-<version>/. $(pkg_SRCDIR) is identical, except when
$(pkg_SUBDIR) is used, in which case $(pkg_SRCDIR) is
$(O)/build/<name>-<version>/$(pkg_SUBDIR).

When possible use $(@D), like we're doing in all packages. This will
facilitate future changes in the package infrastructure.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit b1791fe7c10bc312328926b45108553dbc674254)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/ffmpeg/ffmpeg.mk | 2 +-
 package/libvpx/libvpx.mk | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/ffmpeg/ffmpeg.mk b/package/ffmpeg/ffmpeg.mk
index 1e8fd660c269..31fce0c5dafd 100644
--- a/package/ffmpeg/ffmpeg.mk
+++ b/package/ffmpeg/ffmpeg.mk
@@ -619,7 +619,7 @@ FFMPEG_CONF_OPTS += $(call qstrip,$(BR2_PACKAGE_FFMPEG_EXTRACONF))
 
 # Override FFMPEG_CONFIGURE_CMDS: FFmpeg does not support --target and others
 define FFMPEG_CONFIGURE_CMDS
-	(cd $(FFMPEG_SRCDIR) && rm -rf config.cache && \
+	(cd $(@D) && rm -rf config.cache && \
 	$(TARGET_CONFIGURE_OPTS) \
 	$(TARGET_CONFIGURE_ARGS) \
 	$(FFMPEG_CONF_ENV) \
diff --git a/package/libvpx/libvpx.mk b/package/libvpx/libvpx.mk
index d6b84ffec37f..2523e7ca9931 100644
--- a/package/libvpx/libvpx.mk
+++ b/package/libvpx/libvpx.mk
@@ -30,7 +30,7 @@ endif
 
 # This is not a true autotools package.  It is based on the ffmpeg build system
 define LIBVPX_CONFIGURE_CMDS
-	(cd $(LIBVPX_SRCDIR) && rm -rf config.cache && \
+	(cd $(@D) && rm -rf config.cache && \
 	$(TARGET_CONFIGURE_OPTS) \
 	$(TARGET_CONFIGURE_ARGS) \
 	$(LIBVPX_CONF_ENV) \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
