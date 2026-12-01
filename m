Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DD1606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TTL+EcM6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C88C810C7;
	Tue,  1 Dec 2026 18:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7B4cazE260Pe; Tue,  1 Dec 2026 18:34:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 430F580E51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796150098;
	b=EWGKtED2zoc6UXgQx830bz0rATJPClGCd84frl8cf3Iy0/WvE/+jc9HelV63ZD4o6TuZ
	 UJY/AXoAVx5QrJFEINjgCP9/BupENyKHnLGqjlLPX4gIiQQ6xUgdWVByhth6hHFb5Q1uQ
	 M2pwfi2RZB1cO17r3ROm8yZTLb2AJ61WyJTIlAXX2ILMhbw713qKUEF3+Ca/fmDZ6N/CC
	 0Z7HNIiXsFx9bc+VjUlhn1ICNGijaEraOiQ6ftgOJGasW+EmuTND4REoIBNJvoLem+LTW
	 IJY1uFPyc3Y244d2h5XXpn7xMqSNWSxEFycSeMggzSCeGOBfkVXaCXNRMZvssikQsCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796150098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=9r75MuZxurS4ShwmGyTck+TcMYAQ2NQKSsHxpBv3oYk=;
	b=D4W46a5BOfnamNn6JwC9wrmThvx0mdG9ISCmKbhAb4q17QhJIezcYPKUPkHIoEPEa6v0
	 Fs96chr3Gt2ivKc814lWeT9DTujDI4Ip078ym8VBsyn0V83CBgJOY9u+u/VtSfAuNNaxQ
	 CTSEVAczLEXNYGj/0FoHwoTAK8Q5FtsEkzjhjdnB1aizfr5wHXb2Tc3F9po5+z8CNKnIX
	 IBtWoBYzApH7UBU00sUMrW5q0UzAesAuuvo9bOAd0XM5d6bRuGXXUofQnsRN3HS1PjYj/
	 s1OxEMdkbKQwCvIt7R88S/R1jQqihHyiY6ha7tjfkXuZ2Jtomp2wCvZQz11GcgKKU8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796150098;
	bh=9r75MuZxurS4ShwmGyTck+TcMYAQ2NQKSsHxpBv3oYk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TTL+EcM6tyw5B1JdIix8xenIZy+D8sQfj5u+2hjaMRiJ96+PGzv95QUx3hLHA7b4C
	 pSRNRoElCjzxjQc8Jfq5HUuisFsuwNeKZ9MXEpYm/xyd5l9nMAhHbHvGCP5mssbs0V
	 5jJwcbnH1E1OQSrpfXnIaicjLjMFcJd5OCm/Dk94P3C70gYQnVujuuINCmv/j64jKM
	 Ml7L0lt2TKq+xAWY24SeE5vsCiyD2ilMhHmU2DJqof1lb7wS6PzbB5t3eUOeg6XEdi
	 a0PK2OYRhgx8DuaVZMKR3ISA9kga1JsIjAyocG95G4BrosWay6xkP/MiQNkuMH2XD4
	 SH+cHCnokyT8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 430F580E51;
	Tue,  1 Dec 2026 18:34:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 491DA4E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:34:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3A9E480E51
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVbnG6KNRhlq for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 364CA80E45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 364CA80E45
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:34:54 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796150092; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:T0AGQG23EG706SrzKpoG8I/H58Md
 uYOgabi0dLulDg13MYdScZPxX69q7F1LpFcEfR+I1dJwzmwAdsBSdQX9vwNcoYUDOLzwPdCVgCQ
 kpy67roWZCrK4pDdHETmuM9pk8jUS/DfbmH7w28nG3lrWLdFkiIhRq8G3biaqsDE6jT7q6wHvsa
 16S2V6D2YnQbh58tooitihUSkuHLuurBxaOGrrlrcqToMIpTsiFUPBrhKXRmhH7XARC9qqHGO3T
 GPVmZHnAVehV2+9KOZydgrQg0FaFWQTr//hj9WG15Rwd9u5Mo61clf7przNImGqRSMF8zObwwFK
 8ggCJhXsCXbv7Q==;
Message-Instance: m=1; h=sha256: ldXWaZF+3UWvfNYj9j5KuifplmHc1o96myvb0B08nUM=:
 VN+OFZqdb0p89DH2YqB6YinpSLv7T+4B0qLBJIKO09c=, sha512:
 zbR76p/GABG4+oLLUG77HdiS/kpN/kC+LyLZ2Zka130GUkBv7mcyApBjnsVyKtawm15Z9pa6MSEEWcsBh45Y+A==:
 Bmb7M3zJptmstL0gpatntDEjcp+QdPDOC5kp4utDDQKQ8gc70wmETNLQ60p1QX/M0aE8exv/SDY32hiw3Tmlfg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N79yG-1yZOQw1MJI-00zNGx; Tue, 01
 Dec 2026 19:31:46 +0100
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 19:31:34 +0100
Message-ID: <20261201183135.4135021-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201183135.4135021-1-fiona.klute@gmx.de>
References: <20261201183135.4135021-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:Wqsc1FW8bDo1lvtwZKlYoDP6eVxczobXjzegrCGm6nru8yvcJQZ
 /WaosaeiM8MT7A83R4wzozLc+lJdz2pF1JSMXnyhK84vMAjbjEGHhHsTCxBlGlJIbvEgO2B
 qDy7oExBoq7/2CA1VrbQ26Y2zR+GZWSjHDeZazBUFYg/6ghFxPFpqUnctdeckNBfUb59xkw
 bdYSoqXe5Exf2RbP3ds3w==
UI-OutboundReport: notjunk:1;M01:P0:tRjMDQMOS/s=;zryfJ/KN25x/9md8D7WfWdc+jHM
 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
 8ZcLxn9Wj5QRs7hgxnlf4=
Subject: [Buildroot] [PATCH next v5 2/3] package/lvm2: depend on libudev if
 enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

If a sufficiently new libudev (>= 176, so actually pretty old) is
found, the udev rules installed by lvm2 request the built-in blkid
implementation of udev, instead of calling "blkid -o udev", which
Busybox's blkid does not provide. A practical effect of that command
failing is that systemd never considers device-mapper block devices as
ready (seen with dm-crypt and dm-verity) when Busybox blkid is
used. So depend on libudev if it is part of the build.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
Changes v2 -> v3:
* clarify commit message

 package/lvm2/lvm2.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/lvm2/lvm2.mk b/package/lvm2/lvm2.mk
index 21fd5134c1..2656d81716 100644
--- a/package/lvm2/lvm2.mk
+++ b/package/lvm2/lvm2.mk
@@ -39,6 +39,9 @@ LVM2_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR)
 
 ifeq ($(BR2_PACKAGE_HAS_UDEV),y)
 LVM2_CONF_OPTS += --enable-udev_rules
+ifeq ($(BR2_PACKAGE_HAS_LIBUDEV),y)
+LVM2_DEPENDENCIES += libudev
+endif
 endif
 
 ifeq ($(BR2_PACKAGE_LIBSELINUX),y)
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
