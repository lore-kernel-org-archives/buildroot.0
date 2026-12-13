Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4BA606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 18:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rMJCHQ/k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT9lhelJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 007BE4068B;
	Sun, 13 Dec 2026 18:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id irQqV0_qNk4b; Sun, 13 Dec 2026 18:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58ACD4062F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797188084;
	b=NTbI8aMdv0bD/23dlx8zpfw8OpqOvXUdawqVO/Z3jLQ0oA27McCR9o7Tjcy0wUTdFVHY
	 7koCi+sG64LdMpYEDSGgyv4oJKpjlrRX03mRuoJAGM+JMdgXANmQ9vW/hKKa74sImYIkK
	 9Ch9fHn9/w0s6bJDBBOBPDR7MVhswNzpHy0Q2f2RoQwSD0H3PGb2x/XdYmT/STvWHrOZv
	 68jT7ngs6i5g3bC85S54FezdR/gWKZwERpYXn76l+TnFyZtdzj8C/YjP5bzv6O97gCrpd
	 +tqc65WxvzGCWjQR3YtwifSIj76R3zoSIvoYZH7fzRdCg2cZo1sFfCnDLQbYC0UAuzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797188084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sp6h34ivGp1Q8I3JBIC9Bzd0YbuwRj+B9BcBNOmlmKg=;
	b=dcZq4GcUfOsRwmH+QtmR0HoEt/n0SYfk7Kr4Kp+ROi2PTjn3rn0O2bhpzuTcJ+6bf/cj
	 VJLrn2K9po80DvueRcjs/g/DKIq31pO782nl3wc45Mu6k9KvhcAX4qgqbuv2OfPX10y59
	 mLEOBkPB4YmhLo/1e6+juBJRG/7zKtQ0zGwBG0RaUyz8xxI1rMdesWfzcjvsWJmcZXkMF
	 wWdUrSgloKjQ7uM0QJ2SF0sByLJ3kiNWfqbSfF2sQrvl5BrOsR+1PemRgc1XOyBxqOzRG
	 n4oqOq8eszUF8/ZcRCr+NY6TTjkUimwNSIYuob4KY+9tLI1BEiD1YnA7QGp6Z89sFsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797188084;
	bh=Sp6h34ivGp1Q8I3JBIC9Bzd0YbuwRj+B9BcBNOmlmKg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rMJCHQ/kh8wOKgfqlKP+4h1vZ5pEC6lRdoptN82+j/7WF3kIjcnCFXZublat21azY
	 5cMoZMzsMuorACzp6YiHTBCVzDoVrIcArmtHNv7zu/6oECBumwC76V5BtCLxe9SdAx
	 xjDNRVOOvrZJ3DYeqbBWrmZ1ia8VCyqwYAKHFb3DFrG6l4cg2o6s9hevx0o0CTfKlY
	 1aJiQRrtzZb3EkDxk3ZvhcQkWrXGh6FLmZta1e71fjqbO1luaFDC8GWWasEsyIfoih
	 x2xd6rqTpLbZHbez1ko/h37A3XJ9cnfDYKuxACSNCLE1coiqc8OFO85DnNMwTRSeZ+
	 X2f8vRjn8Vdbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58ACD4062F;
	Sun, 13 Dec 2026 18:54:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A27E1364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:54:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 879E46063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TK3h9IvKy5GP for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 18:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E62DD605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::836"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com;
 envelope-from=eagle.alexander923@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DT9lhelJ
Received: from mail-qt1-x836.google.com (mail-qt1-x836.google.com
 [IPv6:2607:f8b0:4864:20::836])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E62DD605E6
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:54:40 +0000 (UTC)
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-55eb0cae896so8741251cf.3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797188079; x=1797792879; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NsJPOOkY5uLi4snZeZs5VW5whzxj7jAcIy4qSNL2QXc=;
 b=DT9lhelJGsFL4kloFqpcmpcu6WFl28L5UsIZHlnD6kkEL29t67xx/AuAYJ/hwo+8wZ
 hNkkL7EDqQNYAgxTU3tmfH207pn3dOky6/j/2scvWN0kTGuVBH/B9/Xb/oPgwUO4lVye
 VsOleSlrbXx1xO8OEyuNcEvINsdgVYrlrv2OP/riJCSkfTLwvkgh2aGYEnocivFwwlgj
 fLI+8trbod9sZHUsguiQW86b6xmLElu1s+YDkEQRkSoyO44Eri3VfGea8X24B49JQl0O
 pjbZAUSRi/Hwm5PcXrWnH1/3vV6Ht7lWBWcxF8Hra0WP+dVDCsCjBsTjLD44novzgbt1
 TaGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797188079; x=1797792879;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NsJPOOkY5uLi4snZeZs5VW5whzxj7jAcIy4qSNL2QXc=;
 b=0g07MqENthmRS9dX2IRUJ5Rf+OmD7ot0aytWFNkEXF6ycu/w76ThuMkfp+r+Z9h8a3
 BARcBuhBV+ynr0xaKQ20KsGbEpGbRRQMuy5lW5lq53Tcu1A0g4zRSmRGPucXWmU7jUWz
 /WBsv2aHujNL5NENOlx1WKnARxUvsBwDTF7oNCGRc5B6CcKhZlFQ5XspCz+xCBposXDa
 3UxORPREgRLVo1AuThnmvT5nGLleIvYSQOpFmW370ggT9Maqi6NiYQ/d8mqrjylu4xNS
 B6KXg276jfjUlywT6k5GLKFxHG+d3kwBdu6UT1wv3YgCRdDjoajBZ0C+hMYqm7Yson9w
 48VQ==
X-Gm-Message-State: APuU4Z8lj7DY6IG3qWa/tv4EBAEqGuhTHsS1YUzSttoxI75M5NduZOie
 JluJ6Unoq+hJHn/c8aiXLPFQzievoSH8MM+mDbOtbNnoBne57iC6AkjUYStzCg==
X-Gm-Gg: AZFdTZcg7IjbeXUz3kxh0gxA4k3742eghWZR5cJ3CjIfGQgRI17UPkJL2DcavT4gbiy
 NxBWDJdBSkxJyL6zP2rHRBoAZoJuKaBsdIv67tBMFChNceSWgGZutFitJZ9lbcmVOTExecqAukl
 0TegsUa1vBu4qaFuvGcDv8oxrpanZ1cgOHmILC2pGbTQi7A+zfSe8fsLTkbAKueKyBJztzbSwMP
 nSzo2nZ8jhTfuKq0bGStsKpdSbdBIVx+NNiRa7h/QOIPn1ZaNcWxjIn8n0h2HAf7aOPfyGM3ir4
 yVGcd98ElqhJzlT5+HnTgrq91VIdZ7Y+aZRw/S0h9BxsTQzlzWYALqVbhwPa8NK/8HIs8leypqL
 LH9yQGZfVmB8JW3VnDPLAWVKJIEQxiuSFyejymYYqhKQhcp+t4WwAuTqaWbCk0jWt7w3a4KnXPe
 2NFNs+rQM8UNiijFfQJ+2doFJmYGEPcYId+fnWqupwd3ULDSluTB6ixc++W/ljqDiMreKn9556Z
 5fjAnTEKSG4uctmatrfeE3Cc/FN8MvcbsG0ib2k9/g1qtYsJGylpPzMtCBp+x5SIo5hM+EhM1t3
 eAPyTvPj0DTIaNs0Z7oMltZ8y4bix150tYE=
X-Received: by 2002:a05:622a:164f:b0:532:d202:3280 with SMTP id
 d75a77b69052e-55eab58c3ffmr83154411cf.17.1797188079515; 
 Sun, 13 Dec 2026 10:54:39 -0800 (PST)
Received: from gentoo ([95.161.223.236]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407c28d97sm18444496d6.29.2026.12.13.10.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 10:54:39 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: buildroot@buildroot.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Sun, 13 Dec 2026 21:54:27 +0300
Message-ID: <20261213185427.3241073-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] boot/barebox: bump version to 2026.11.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release announcement:
https://lists.infradead.org/pipermail/barebox/2026-November/058143.html

Besides the version and its hashes, the way the architecture name is
passed to barebox is updated. Buildroot still translates two names the
way barebox expected them years ago:

 - arm64 was mapped to ARCH=arm, because barebox kept both instruction
   sets in arch/arm. barebox accepts ARCH=arm64 since v2020.05.0, and
   since v2026.08.0 ARCH=arm for a 64-bit build only produces a
   deprecation warning, which becomes an error with a clang toolchain.

 - powerpc was mapped to ARCH=ppc, because the directory was once called
   arch/ppc. It was renamed to arch/powerpc in v2020.06.0 and ppc is
   kept only as a backwards compatibility alias.

Both translations produce byte-identical images to the names they map to
(verified by building p2020rdb_defconfig and multi_v8_defconfig with both
spellings), so pass the canonical names and keep a special case only for
x86, where the kernel-style i386/x86_64 names need to become x86.

The rest of the integration is unchanged in the new release:

 - barebox-flash-images and barebox-flash-image are still produced, so
   the default image installation path keeps working;
 - scripts/bareboxenv is still built unconditionally and
   CONFIG_BAREBOXENV_TARGET still gates bareboxenv-target;
 - CONFIG_DEFAULT_ENVIRONMENT and CONFIG_DEFAULT_ENVIRONMENT_PATH are
   unchanged, so the custom environment support keeps working.

Note that barebox merged socfpga-xload-2_defconfig into
socfpga-xload_defconfig in 2024, so a configuration pairing
BR2_TARGET_BAREBOX_AUX with BR2_TARGET_BAREBOX_AUX_BOARD_DEFCONFIG =
"socfpga-xload-2" has to switch to "socfpga-xload" when using the latest
version. The only in-tree user of that defconfig,
terasic_de10nano_cyclone5_defconfig, pins an older release and is
unaffected.

Custom versions older than v2020.05.0 do not understand ARCH=arm64, but
they cannot be built with a current toolchain anyway.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 boot/barebox/Config.in    |  4 ++--
 boot/barebox/barebox.hash |  6 +++---
 boot/barebox/barebox.mk   | 10 +++-------
 3 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/boot/barebox/Config.in b/boot/barebox/Config.in
index 6ee97ffe02..a843914bcd 100644
--- a/boot/barebox/Config.in
+++ b/boot/barebox/Config.in
@@ -12,7 +12,7 @@ choice
 	  Select the specific Barebox version you want to use
 
 config BR2_TARGET_BAREBOX_LATEST_VERSION
-	bool "2022.12.0"
+	bool "2026.11.0"
 
 config BR2_TARGET_BAREBOX_CUSTOM_VERSION
 	bool "Custom version"
@@ -40,7 +40,7 @@ endif
 
 config BR2_TARGET_BAREBOX_VERSION
 	string
-	default "2022.12.0"	if BR2_TARGET_BAREBOX_LATEST_VERSION
+	default "2026.11.0"	if BR2_TARGET_BAREBOX_LATEST_VERSION
 	default BR2_TARGET_BAREBOX_CUSTOM_VERSION_VALUE if BR2_TARGET_BAREBOX_CUSTOM_VERSION
 	default "custom"	if BR2_TARGET_BAREBOX_CUSTOM_TARBALL
 	default BR2_TARGET_BAREBOX_CUSTOM_GIT_VERSION if BR2_TARGET_BAREBOX_CUSTOM_GIT
diff --git a/boot/barebox/barebox.hash b/boot/barebox/barebox.hash
index 161fc43d43..dd6de83eb1 100644
--- a/boot/barebox/barebox.hash
+++ b/boot/barebox/barebox.hash
@@ -1,8 +1,8 @@
-# From https://www.barebox.org/download/barebox-2022.12.0.tar.bz2.md5
-md5  e4bf25cbf1e0b0c9a67ee56214617b9c  barebox-2022.12.0.tar.bz2
+# From https://www.barebox.org/download/barebox-2026.11.0.tar.bz2.md5
+md5  4dc92c940ccc87e92b5b0a1f8af680ed  barebox-2026.11.0.tar.bz2
 
 # Locally calculated
-sha256  9f570d4ae089560bd6c17b2b7d21cdb6557ecb00612c77ecee72ac47575a6b74  barebox-2022.12.0.tar.bz2
+sha256  81e10862fd4178aa10d8704e98f023c47ed7d1597f15e31d04e369599e1bd160  barebox-2026.11.0.tar.bz2
 
 # License files, locally computed
 sha256  ab1122aa9f9073ad1ec824edcd970b16a6a7881a34a18fd56c080debb2dca5d4  COPYING
diff --git a/boot/barebox/barebox.mk b/boot/barebox/barebox.mk
index cbd6f9313c..d05d4a0c39 100644
--- a/boot/barebox/barebox.mk
+++ b/boot/barebox/barebox.mk
@@ -65,14 +65,10 @@ ifneq ($$(BR2_TARGET_$(1)_BAREBOXENV),y)
 $(1)_INSTALL_TARGET = NO
 endif
 
-ifeq ($$(NORMALIZED_ARCH),i386)
+# barebox uses the single name x86 for both 32-bit and 64-bit builds;
+# all the other architecture names match NORMALIZED_ARCH as-is.
+ifneq ($$(filter $$(NORMALIZED_ARCH),i386 x86_64),)
 $(1)_ARCH = x86
-else ifeq ($$(NORMALIZED_ARCH),x86_64)
-$(1)_ARCH = x86
-else ifeq ($$(NORMALIZED_ARCH),powerpc)
-$(1)_ARCH = ppc
-else ifeq ($$(NORMALIZED_ARCH),arm64)
-$(1)_ARCH = arm
 else
 $(1)_ARCH = $$(NORMALIZED_ARCH)
 endif
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
