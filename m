Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D605B606A338
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gidhOn6X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QkY/gAND
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE8A360AA4;
	Thu, 10 Dec 2026 14:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V0SbdCBR8bgU; Thu, 10 Dec 2026 14:09:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D3963608CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911772;
	b=basycqrkPBgnZZZy/0wWrxm1Yr8j2ALEomR12k6oD0t+FBvde+sSShPxuY32S12xpOyp
	 toUvoSKXR7dv0r2D0X0LvO2XlW2XrsJJLJZ/NQvUic7Ijbx3+DUWZKQFG10gN4hv1WKd5
	 jFbUP+MHBN1S5n0vteFj4G3uVPQ39V1fZzw5cZ5i4BwmoAsbjaHMZJafDqmdvJhDZGog1
	 Js+wFE2oP6zCkaCAyYzLpscrynA1ukH0fBh4MBIZZ465U8TB2+24ijh09UY8IiZ2J07ny
	 LSbSvkN2qEqc6SX3XPbGeaQdk414wTRD7m4JrtqCmsmtLqI7LStanQCKc03/UvwKErA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hsVLFr9RiNztjPWlcr56KssM71hLPziFAkPzswieQqc=;
	b=JMU43SnKiBY/juxPViBJGvTohpztE2o6W+6P9NxmZY/tTJ+Dc3kWgj5G5/0ms4agt3xE
	 6G3eCThL3QEbK0bVEGdQnkbiHol5IARcOlx1mF1Nzv4+2HIyA960J4gkqWtzOC0wcaGrD
	 bRYquLm/u+cZVogZ5pY2asyqQKLDd8oB6ncTPZONI+P2ypxD1s3v4P6PH+7I/qcAW6woB
	 IPu19cbHf5hMlioXj1gjQveua2BZ9SnIGem+hZ6dsL8QMxa0B9CiT/qUu9wA3m6zhGunW
	 JUiBdvCxwKjnp7CYUbrXwMSm8mUDkYD6xY1N58Ecu1/pCSnGfXAu7cu8Wl9q3VP67Eg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="QkY/gAND";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911771;
	bh=hsVLFr9RiNztjPWlcr56KssM71hLPziFAkPzswieQqc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gidhOn6XYKoAusPamyo3SymGFXi3HG8V/50/kEYFDk+mI0Xl7gHLodxmtScZa0bCp
	 qyvT8ZDFhvHjpWOg1qEg/2bpEl2Yb0JWt95Nkg6lVqULTryLMBcpnl81lTwB5VR+V7
	 YMTs2OSoS9XcSP+L8/wAyo4hBjMDgh6OjcRsMPL8esCEii9jTEVa1+dGa3qP0FuTe0
	 2xpQxMQf9w1QfzmBJ3Us+JhKhlz3Y0HdYdcB+/794tEyrrN3EPLq/Pbmc2k7/XV3J9
	 P+ccoxul0EEVx8V+r24/3Sce4JnAV8n/q0ILe8U+tv31MXWe1RzgcuB2zqZFUKapZ6
	 R8ZCPkJjCSW5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3963608CB;
	Thu, 10 Dec 2026 14:09:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 969F7478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 884F6608CB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SudhiNwIf1qF for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 66D34608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QkY/gAND
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 66D34608C7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id beprxcp7i6VShbeprxX74d; Thu, 10 Dec 2026 15:09:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911768; bh=z8ZGJa2RN6/0IJxDGll9DvZuB7wKzArE6RmwAYpnt0I=;
 h=From:To:Subject:Date:MIME-Version;
 b=QkY/gANDq/uGxZD627HoCFyMjE/RW3dlpOElQOPXaZ1q7PZu+4SQ5ZqdVtD74mmKJ
 ScJEnIuFSwGh+wHBvhgDxhkLEvbVLhZrsHpPMGQx3WRTmbYVqlTLmjS45eEU+3oWwa
 Rv47xhXFTOIbdTm7ymyoGT2Kk34c6M9qyAc/nSGTjWrWcYSo/Cr16sIUBxpOwnP6Ug
 guQfONaAH45h6cyShlezct03DL2tbZ04vWJZ4EmTcpknu3CxY3/Y5kxXw4UIwxYaX+
 zqOCJkcUoPFpwy0ArhdSQlJii5DasOCQ7hSCqr+TlFXLFkEtqaaGhYUdDMX1y2ek02
 UdVl1nKxgMWjg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: hi@senzilla.io,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:27 +0100
Message-ID: <20261210140927.1422490-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHh2E0TWgGOunFK8pFU/r8SVUEkxGqbmanBjmhDkNCyOL+ZFH6VNITRasWWLNn7fx8v0hPUeVmisqV4wUWGTWFKguiSIl/g8jkMCdzxaQjjarvGMy7wE
 mNNFg7JjNrSLwuzyyc/koskeyCXW1n6tDQzDhINWHo+/6+t5O39CzEaIS4c1vqGUvlOXr/9gstuVe/LvoRgITL638WbHa1x9HsbqGdaSggnZjGb+z43YIZdS
 M/c01jPlBm/TQgR8uRcWmiFyvobBL2NL2F7itJlHntoylwOUH4Q7+RE9I3l4KKKR+JIbeEYV5s9vpeLuKtfmUg==
Subject: [Buildroot] [PATCH v2] boot/edk2: use the target compiler for X64
 on non-x86 hosts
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the IA32 and X64 architectures, the edk2 GCC toolchain takes the
compiler prefix from the GCC_BIN environment variable, not from
GCC_<ARCH>_PREFIX as for the other architectures:

  DEFINE GCC_IA32_PREFIX         = ENV(GCC_BIN)
  DEFINE GCC_X64_PREFIX          = ENV(GCC_BIN)

So the X64 platforms are built with the host gcc, which only works
when the host is an x86_64 machine. On other hosts, the build fails
with:

gcc: error: unrecognized command-line option '-m64'
gcc: error: unrecognized command-line option '-maccumulate-outgoing-args'
gcc: error: unrecognized command-line option '-mno-red-zone'

Set GCC_BIN to the target cross-compiler prefix for X64.

Fixes: 1074a37e783b ("boot/edk2: new package")
Fixes:
https://autobuild.buildroot.org/results/ac2/ac2dbcfa9238cb1ce0742a7a51cf9693fc1fa99b
https://autobuild.buildroot.org/results/d79/d7906ffcf87be6270047e4eb2e4f95317e39ff4a
https://autobuild.buildroot.org/results/b30/b303363fb87d26a0454358a24c490077f256bd46
https://autobuild.buildroot.org/results/b74/b745d02b197fff25e123baf58b490b8360debfb1
https://autobuild.buildroot.org/results/1f9/1f903f1da4239be9cd8782e7920a49f3a2b120f3
https://autobuild.buildroot.org/results/a41/a415f14cfaabdb2700f1bd960915daca12b6083c

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
---
 boot/edk2/edk2.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/boot/edk2/edk2.mk b/boot/edk2/edk2.mk
index 81a9dfddd3..63ed54d424 100644
--- a/boot/edk2/edk2.mk
+++ b/boot/edk2/edk2.mk
@@ -138,6 +138,12 @@ EDK2_BUILD_ENV += \
 	NASM_PREFIX=$(HOST_DIR)/bin/ \
 	GCC_$(EDK2_ARCH)_PREFIX=$(TARGET_CROSS)
 
+# For IA32 and X64, the GCC toolchain does not use GCC_<ARCH>_PREFIX,
+# but GCC_BIN as compiler prefix.
+ifeq ($(EDK2_ARCH),X64)
+EDK2_BUILD_ENV += GCC_BIN=$(TARGET_CROSS)
+endif
+
 EDK2_BUILD_OPTS += \
 	-t GCC \
 	-n $(BR2_JLEVEL) \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
