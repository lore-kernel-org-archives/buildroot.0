Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FB4606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dtZ0O0JO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98CE0409F1;
	Fri,  1 Jan 2027 15:27:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7prShhryAC1C; Fri,  1 Jan 2027 15:27:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 103E7408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798817246;
	b=noNHLaCSq0IHMJT3/2PGRvdnW5pj8lr/wrvy4/65tepzPUDEHTAToJdGzSFd+JPc4HBG
	 VgTziwm7fi2F9gTHE54APSlWdeMxO+N/woP59vO+m+RqG7R3NCkqB0Bd1P7CGBGJi9MJq
	 UtvrilBn6N/+jAZUSj/4TNnvbAfV8jgxXbW3vxA8wsofuJSsupdWZ4ZheNP0x6/zY61lS
	 ev80kLMdNjztCh5SNKguNXjok6GVtuzem+ZfSS0rzHzZqddl6vj6RB/C8e/uIz6vdD2ku
	 349rwn4LG9fzHysTxCoT1p0iq3KSCjAW/Mhpu1btAMHnLSnMIKVCwsxO53dLqswnx4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798817246;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YhP3TOCR8UM8GETJVtG3t3UH8pje2ahknDWAJGNnBpQ=;
	b=NoBgCFUk1ZyInD/V2ID5iZQNnmE0pMh7DXBchSDEvKgtCe2pEL0WTMaCA9uiPoZh9qQE
	 nj6+CTxiOqy8KyPfceboBxO3muExn4kDBcIlYDA8nrYJKvcX2OwDMamT9mNN3LIjOjAmk
	 awdGqza2EG2sVmJg766Khc0L/wNVZJWWyMPVyWAEIvCCAyrC0miGzh1lFXQfqmxp10G4v
	 /SvcgRmsSjSQaaS2r+AxoPoGLdGXXVfoI2qjjk15h4TKwY5oBoiUv0kkUl0wg+Zq5da80
	 Kg/PBOsWwoTqy2DDpkfCldHporFba0OcbwGI1apOZ2fJKgRJzgEw3nK9Ln5+hibDDeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798817246;
	bh=YhP3TOCR8UM8GETJVtG3t3UH8pje2ahknDWAJGNnBpQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dtZ0O0JOOgEskbza3Y0wPBRfaD1OfGoPpPkk4UhGhRH4UN9TVC23WojAQtDDGtwU4
	 k4a1POkMfbhPrB1kblAgzUV3dvptqvG1E8XNWsXtuSU5DY4XFmT4CK0sJoiwEJgw0x
	 pmyKGu7yLiWKnVumIY4EGW7wv1i9j9FBlLmwlFYLYTbo6tqcKpwGvdk2Jyl+3eKP5G
	 vNk1Ra9dHw3UIXvf2QAibVObA6jLgaQ7tEs/wFn16uwu65AxIibIGg4gosDVQt+a8x
	 RPylqecYx0nZbhLqCgd91WG+Phpf0tlx6/P0Krdhp3i3/e3vKYb686l2GFdiV9zGLz
	 GiO5Dr9a/e3xA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 103E7408E3;
	Fri,  1 Jan 2027 15:27:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AAE3960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6EEAF80827
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DStyg5BELkOK for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:27:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0D82180807
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0D82180807
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id BB7AD1A03C4;
 Fri,  1 Jan 2027 15:27:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 90D31608D0;
 Fri,  1 Jan 2027 15:27:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6E6B91155006C; Fri, 01 Jan 2027 16:27:18 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Daniel Price <daniel.price@gmail.com>, Martin Bark <martin@barkynet.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Fri,  1 Jan 2027 16:27:08 +0100
Message-ID: <20270101152711.1163767-2-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
References: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/3] package/nodejs: factorize target configure
 environment
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The target Node.js configure and build commands both pass the same
environment variables: TARGET_CONFIGURE_OPTS, PATH, LDFLAGS and LD.
Factorize those into NODEJS_SRC_CONF_ENV, which is used both by
NODEJS_SRC_CONFIGURE_CMDS and NODEJS_SRC_MAKE_OPTS.

This is a preparation commit for adding CFLAGS/CXXFLAGS overrides in a
single place.

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/nodejs/nodejs-src/nodejs-src.mk | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/package/nodejs/nodejs-src/nodejs-src.mk b/package/nodejs/nodejs-src/nodejs-src.mk
index 30e72743a1..bae6185518 100644
--- a/package/nodejs/nodejs-src/nodejs-src.mk
+++ b/package/nodejs/nodejs-src/nodejs-src.mk
@@ -53,12 +53,15 @@ HOST_NODEJS_SRC_MAKE_OPTS = \
 	PATH=$(@D)/bin:$(BR_PATH) \
 	JOBS=$(PARALLEL_JOBS)
 
-NODEJS_SRC_MAKE_OPTS = \
+NODEJS_SRC_CONF_ENV = \
 	$(TARGET_CONFIGURE_OPTS) \
-	NO_LOAD=cctest.target.mk \
 	PATH=$(@D)/bin:$(BR_PATH) \
 	LDFLAGS="$(NODEJS_SRC_LDFLAGS)" \
-	LD="$(TARGET_CXX)" \
+	LD="$(TARGET_CXX)"
+
+NODEJS_SRC_MAKE_OPTS = \
+	$(NODEJS_SRC_CONF_ENV) \
+	NO_LOAD=cctest.target.mk \
 	JOBS=$(PARALLEL_JOBS)
 
 # nodejs's build system uses python which can be a symlink to an unsupported
@@ -206,10 +209,7 @@ HOST_NODEJS_SRC_PRE_CONFIGURE_HOOKS += HOST_NODEJS_SRC_WRAPPER_FIXUP
 
 define NODEJS_SRC_CONFIGURE_CMDS
 	(cd $(@D); \
-		$(TARGET_CONFIGURE_OPTS) \
-		PATH=$(@D)/bin:$(BR_PATH) \
-		LDFLAGS="$(NODEJS_SRC_LDFLAGS)" \
-		LD="$(TARGET_CXX)" \
+		$(NODEJS_SRC_CONF_ENV) \
 		PYTHON=$(HOST_DIR)/bin/python3 \
 		$(HOST_DIR)/bin/python3 configure.py \
 		--prefix=/usr \
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
