Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE44606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gh7t5le7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=GfjEv4D/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F346B60629;
	Tue, 29 Dec 2026 21:46:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5kp5nVPxtyNl; Tue, 29 Dec 2026 21:46:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1FB00606BA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798580805;
	b=CNnrQ7rddw/2bT5tR8MPHAH2bvxCM5bmjWJAJP4xyHIWdaJ6w1YpEMg407e0+uFaW0ne
	 VM21dT0REKnAuKYb6vBdxJcKhvImaSazEb/5ovqXBkp3UlXI+1UrsZYh410MLIHL5bLzs
	 kyHgbVJDze3i4l8Yuy5Ge9tmcWZepWCd8y1KGc02NL+radwfFykq7Hopm0WUcbrx/8Tnf
	 AKxMyVfOu9eNUXDHlkIg0uHHq48fLfoAls4ySeRx7RXLajVRn3n8zXFfyJMmm69oS8+xe
	 A+4iVQvsuOCuG0K/Q6abKDq0Zwvh8pOPM34tb6fV8K31hxmlhekwYicrrJiwyAtdHKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=CwCGj+moWJQTiDW3uMZoCSCLVzuQ/z8YRv0PkYoIAmI=;
	b=G2iAMH1rdnnpUkP/JCmRLlq6X03nSuM7mcCJYsyROxRbntFX4aUGXogcPQSa6D2iU1l7
	 yWqvtslpbhJDoPCaLp9OcwQpdPPVIT8GexOLsb2N2+fSjQLfTqKpaefItKXMQCD/zqgiV
	 6mk+c9AbyS62xFuuTIVURrlBQ/Ki1oLpQLe7OxFMAbkkxd2LDrWNkChlkffBes3k+q76E
	 THwqTH/Pz+/qRC1aDwDTiMKOmqD7r6zHm1E30wvZ1ZXPVrJASubSUW454IRT2svxi82sy
	 +PQ1K1EALCklb6OWsDz/sn/8kwsr84gjDB68AKfFL7DX9ZzIOGIhdveEa4Mgli5Mo1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798580805;
	bh=CwCGj+moWJQTiDW3uMZoCSCLVzuQ/z8YRv0PkYoIAmI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Gh7t5le7DjYBGdYGaRLAXskznN/6QStgVrRtDzM2RUG2Sepx/ra/QhB+GAJQkxSQb
	 OFYHT+UtrR8XQdnhp7WmbBWWi2m6RF/s7RdgriGqMlNG7ff9NEq4BXs3/850YYA1HC
	 Zjg1/jNs6MrgRHKdpqU3D8s/apAb7OFu5HzrWdZ5VoP82IlERbhbxG/2ZLJGzXRxVR
	 dPy+aRZGanDzRF0zv5emJFRFWRRvR+7RqvsapKddkMrdPzj6W8GiXIX5fsrk2gSyyx
	 R/7MhI0WvdwM7TWHqJaPUvZ513iBxO1FaOisvCccRdriTJltILik2x4j81u067+z84
	 jz1cf6Mc9S/pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FB00606BA;
	Tue, 29 Dec 2026 21:46:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CEF8E760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:46:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC2774054E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EMWiEGP0tZHn for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E84F40549
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GfjEv4D/
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9E84F40549
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:46:42 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5a81651150so95307766b.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798580800; x=1799185600; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LBAnV0pAWjJfXGzWGix4gtaScV673ZVDeUzZKCU2erI=;
 b=GfjEv4D/5hRtaJw4awQeKPkXEagaX53mpxdjp0wpRg0IyHkLQmAoO6ysForLDcNv2J
 2oogE06Li28RjJym4tqY6PcJz5htYtq0yzY0TboKiuiWRL9mb9KLH8K6tFhkjXEkWsQC
 dcaF36k9woDa9JRMNsbrpDmXEsuxv3gsiNfT9HnhbqYVRaFh2N16DfNL+wFQe+j6hoAC
 /TJoZGlcyXhqCTaYyeWqjdFfDJvjijrk3kzmKqL618lU2/vmm2VRs1YKAXwMginMzcFF
 N2igdrDb6ZQfTg5lBeyXHd6BJVtDxmslv5/R+8sx0OlMHgj7bORvpMJI2NA6Gsu8Pzsk
 ToxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580800; x=1799185600;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LBAnV0pAWjJfXGzWGix4gtaScV673ZVDeUzZKCU2erI=;
 b=Ng0w6f68sXujSirhXd5hyPsULgLPasd+XL0HLErASYMAeayxxRI5akzDZFtPmIorBj
 RvdkUr4AFibaSLPmb3xSs+zRB77qj9g6qwANdmjgnNal4+yHenQPxLzI59l/Lg38EseO
 dAPMhwhYHZhuE3YF5jc+PPytmmtac1rLu/8ZCKv92GcVJbPIRQfvcHWXjeaHKh/bFDOJ
 bmM9vOy83X7vCkqnrONI9J4CXVWNcHuNJPH+B5WPdzlMzyoTValdFkkloGZXFRFKTPiE
 QYruJ0x9vktliLzFTh6a8OOb9XwY5FjOJfMkeBjIp8eYpB58cldyuLOAhtcuhPlOVyjl
 cPlw==
X-Gm-Message-State: AB4q+uF7275Y6kEbjylGkr6kqy2lx52+Zi/ByNiNja2GeGSVwqQW6+8x
 j7GCzUSNFMdJBKtupfl7KkRWdM4hy6rbemyXaqyMtFM9CutGu7zJ7TodFgiJ7A==
X-Gm-Gg: AZFdTZeP2KjFDVT2alc9QJuHA1ooGOyEoK26JdV5ab4ucv4Fy7thkPaRMRI9a5MEI+h
 wyj0aJt7cHhajMG6DEhqErH16ICo63bDRDKCOxZOUrq9Ea1VXX07KbI4WJSexjeCrm4GoJozezP
 31c0DlH6728QI1R/2Vw3n+M3be67dlHfmnIa/JW9nRugdP2kg6aSGW8qnJKUI4wdYUWTqoQz4OW
 r1QcI/u98paGfJs+yeTLKQgBs7ffwp+gzCi3JsRcsyHwp6Vm9Q6qKvTHaq4azKNiO3RJLm1XAwk
 mCSEBP4bNAOvSR6KfQC0TZ6rqaIbVKLR96WVvKW9MU8V31XrZxhyTBcSesEqS/vWdGeDpzTTdra
 P6AJFfvOBQ07jq58hWZdByEZs2qUhmHM908vF7ssp0dOkn+Gaqt3P4wvhqU1THa8NJMY3ESAz55
 EPltWuDZTfN7aHp8nyCKrBri6Jw6rJu+I2EFCGgk+f9yrxYaZea62ZQf9jphqgd+qZXJrPi1eI7
 D77Tx12XAJFxhgPuDWuP9RGr8WwSiQjYwh50sOy4NmRxyeztxqni45Y2nzhu+2p92+mpaIJdFS0
 CHD/JaemdNC0mTJ86x/DM9lMCqopjw3Zh7SLAucrPpbTZqKjMWE7ucuMZ4+VkXXakQvmd0RD27R
 ozjo8YdGkpjN2ZdVB3kKBsYeXDK/qSQ==
X-Received: by 2002:a17:907:928b:b0:c55:8878:c563 with SMTP id
 a640c23a62f3a-c59ea924b23mr1477056466b.45.1798580800221; 
 Tue, 29 Dec 2026 13:46:40 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f33a0sm907528666b.39.2026.12.29.13.46.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:46:39 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 22:46:39 +0100
Message-Id: <20261229214639.271441-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/imlib2: bump to version 1.13.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://sourceforge.net/projects/enlightenment/files/imlib2-src/1.13.0/

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/imlib2/imlib2.hash | 10 +++++-----
 package/imlib2/imlib2.mk   |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/package/imlib2/imlib2.hash b/package/imlib2/imlib2.hash
index 6623098e64..e4f24152da 100644
--- a/package/imlib2/imlib2.hash
+++ b/package/imlib2/imlib2.hash
@@ -1,9 +1,9 @@
-# From https://sourceforge.net/projects/enlightenment/files/imlib2-src/1.12.7/
-md5  b19079314bdb3948b464203f81383060  imlib2-1.12.7.tar.xz
-sha1  dbe0d336c02644875e0c64bc67bf87fa85ec1d55  imlib2-1.12.7.tar.xz
+# From https://sourceforge.net/projects/enlightenment/files/imlib2-src/1.13.0/
+md5  7f2b9e3482516d699a2683c4ec83f669  imlib2-1.13.0.tar.xz
+sha1  4ca7d97fbd9dc24d981f1c10133211289b3c0438  imlib2-1.13.0.tar.xz
 
-# From https://sourceforge.net/projects/enlightenment/files/imlib2-src/1.12.7/imlib2-1.12.7.sha256
-sha256  d71ee5351cc1914fb01968123d0dcf276740e5af5662943ac47ae60cafa4d13b  imlib2-1.12.7.tar.xz
+# From https://sourceforge.net/projects/enlightenment/files/imlib2-src/1.13.0/imlib2-1.13.0.sha256
+sha256  97d06c64f576de8a28b7e1ed78de0f7d11ec24db1823f1a0398b349515ff7216  imlib2-1.13.0.tar.xz
 
 # Locally computed
 sha256  fb70339dd33a77b6213c7ae067fccf93d04af44ff3f937c61f8863f7970e73f6  COPYING
diff --git a/package/imlib2/imlib2.mk b/package/imlib2/imlib2.mk
index 5ca4322d71..e4f6451fbd 100644
--- a/package/imlib2/imlib2.mk
+++ b/package/imlib2/imlib2.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-IMLIB2_VERSION = 1.12.7
+IMLIB2_VERSION = 1.13.0
 IMLIB2_SOURCE = imlib2-$(IMLIB2_VERSION).tar.xz
 IMLIB2_SITE = http://downloads.sourceforge.net/project/enlightenment/imlib2-src/$(IMLIB2_VERSION)
 IMLIB2_LICENSE = Imlib2
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
