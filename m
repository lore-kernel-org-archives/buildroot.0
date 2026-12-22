Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1147A606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 10:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qLWd9ue2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D57E580B86;
	Tue, 22 Dec 2026 10:12:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EA6K5wbdsTbB; Tue, 22 Dec 2026 10:12:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E59DC80A92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797934331;
	b=Yppu51Qu2Ppnhb9iZpruBq4gombQ+sRmSM340QaJM9fItltMoVL8Td/VsurIMAC+Hu67
	 X2HAhuXCm8seKDnnYHkce0BYZ7E3ZV/zHoRa3JoHJ6RFagbrhU3yKq/uOH8jiYb02bCqv
	 h1P1jK5w24tQ1ROqW+/3tQy6lNh3knVLpwAHWIMSPc1lzMXm3AawLfE+Juaacn0pigrLw
	 EsziK5CthLVuzJ81Tddrn6waGzQJsZESD1j93/+AYNE1Tu0jTpz/4KjtvGOWGON+uu7/U
	 V3m7TEi5GMNB9E5lVvtgRN6zUmbm/swxZ1vw5UDZda5K+4K9uk3LKvI4t0igH1UNy0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797934331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:X-ICL-RepId:mail-alias-created-date:Received:Date:To:
	 Message-ID:MIME-Version:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-JNJ:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PdZtNhPQSVHvDsrGLFoFEzGebt4cOU/tnXBxK4+PKro=;
	b=Wn3SzY8CD1O4Sq98Z1ech00zolgsy5ZtEciyJIfeej8TLPBkXkClSbUIPs3IJAzd79yG
	 kbvywNG1tp/gdFXkyW0TALD6mjbq3BMLxVepwzYXdfCMMh13EFr34UHbb08zYUklXnlPo
	 xSNqIpL79W7c28MCr3r4a3+eHBWIjol5nX9Z5Fha7zbu2dPWw9oAUGJ0M18jEH8ZMpaAJ
	 I12MQ87D13TLdzNI/8u5iPg3LJ+4huAH5MnS/vmh2fJyNBZ6dvg/ULoqKNZvLjfAJOmWC
	 94jomjOgPxyhawCQwj+eQRubH6N+BgxFDVEgloF5wL9u6dPT82s6ov1WDoL0BtADQUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797934331;
	bh=PdZtNhPQSVHvDsrGLFoFEzGebt4cOU/tnXBxK4+PKro=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=qLWd9ue2edI6aMvR1RzYfeGMz5fJic8UMqXDPbH6iQ2hB0rXQTQof9FnDq3CHiMNk
	 dc4eJ9fDIF2YI4HN5/L2ILtHhFVUHg2xfqTzJbnHhTJfCjbKV2dHWVGNsVXh6EvuGy
	 zknODSbxowUET16Qo6DnFcBACP9jf0qolkgWliCsFD7ez013ySEZOQZgSLwcxmZGS9
	 vR8KFZ+wYtGnR4PlOojTxfnTisMb2CSDT0V89B2maWfvdlut6N6GGcZ+8btDKfOPWC
	 2H8xUm7hmmdOKHBE8yQJG2vzzRvZN3r6Lo+NW4DVLNJ0gs00BW3OLrVbPd09vXi7uZ
	 R7NzjxrBmAsuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E59DC80A92;
	Tue, 22 Dec 2026 10:12:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A78D59DF
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:12:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A400C4021E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5izLl9eKLaUm for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 10:12:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 56B7840201
X-Greylist: delayed 4200 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 22 Dec 2026 10:12:08 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:b747:3001:200::20; helo=outbound.st.icloud.com;
 envelope-from=eddywang99@icloud.com; receiver=<UNKNOWN> 
Received: from outbound.st.icloud.com (st-2003c-snip6-2.eps.apple.com
 [IPv6:2a01:b747:3001:200::20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56B7840201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:12:07 +0000 (UTC)
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-7 (Postfix) with ESMTPS id
 529DA18000AB
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:55:28 +0000 (UTC)
X-ICL-RepId: 01a29cf6-78fc-7e11-b60d-9157c693b809
mail-alias-created-date: 1636903491501
Received: from [10.129.134.225] (unknown [17.156.216.30])
 by p00-icloudmta-asmtp-us-east-1a-100-percent-7 (Postfix) with ESMTPSA id
 81BD118000A7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:55:27 +0000 (UTC)
Date: Tue, 22 Dec 2026 16:54:07 +0800
To: buildroot@buildroot.org
Message-ID: <20261222085407.8eba3de82235-1-eddywang99@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3EM4zFPdREhL
 BhSDJdchMbANmUzP1r2PHBgyFJt4o1/1P/2bVSXMlCnsb8v0sayQA9Jygy/gZQvZorJQtuLfVIf
 pFs9A2JA/gIU7GlDkaDOP53V2Buxss4=
X-Proofpoint-ORIG-GUID: 2JebY-HrfDcRd9p4fHufl6RiTcmn8_Wz
X-Authority-Info-Out: v=2.4 cv=KITPn1Fo c=1 sm=1 tr=0 ts=6b2a3b00
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=xjI5mhLiTvIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EYaFdmsEC1CjpenOt5ir:22 a=0doQT5ECK9Mog167zfvZ:22 a=NEAV23lmAAAA:8
 a=9TR9HS15AAAA:20 a=v3ZZPjhaAAAA:8 a=QBQAoxFjAAAA:8 a=VwQbUJbxAAAA:8
 a=HtBctGaLtIZz0muDlggA:9 a=CjuIK1q_8ugA:10 a=IfTRj48Nyq36d1_rU3G3:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: 2JebY-HrfDcRd9p4fHufl6RiTcmn8_Wz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX6q8kcIndCyyB
 Ef7EbnNHG7q5nhPuGYxaehQlAhhY/7Rl7LDrIrUbOgNYhqs1AyoG/fi5mWQsvwenUtLARn2PAVK
 Giptu5dx46KYzka8ZGkz82yQy2fUAnJxY3OndHx+yEGam08qTtJj6mXOAa5UQv8jgE5rrrLNZzX
 1kYwdQESrgtEIG5VYVgH7Xy4rGSbvK73ES+wmZqwtXG98Iax3PoAsTR3CeXGJJMYiDlRNX9YXkA
 99QTmKAuoC0ZgeyeU1M5WFUUmGZNsRG4gAYFItQrx3aEXTKAz3HIhV1EnMMoHiPC+BeEUaeYRW9
 ZjmESCnN6RPxwMi36CECPqY8fOzAFsCDYJnNNlbYLPSi5QYmncIYeZvSqc4RtM=
X-JNJ: AAAAAAAB5pGYfEGLg1SNBVOSXgaNr0kAIxwLGCCCNPhmLirspDZwwvGzOrIJ+UxN0DWQDR
 E0ow5/FXvMJFDa0lB+FP4tYOLqkz3tN0dXmcY4rkBoHF7tp8KKvfFMn1wKxs2o1IXGWffG
 e/eM64H5Oea6M69sMhYhfenc+9/nwHXoav2TdjMIluyuvUXMBcEbMHzt6vC4kT8eH9irUX
 ibL6DO2wBQSGe8kFGc97RvhZREbRFbkc06d5ObNh2YLlCxlfmlGFRY1935042Au50qVeTi
 C4TPABRWkIgYMznddy+l+1PPY1UrjiZSJ56ySErrYz8fmVsVo0N+LSzejOlLWzHyjdsQgX
 AREUpSVg+yEHv9stH6r+viprU03yWOPxQxg4TISxZGWju42wLcfqbuGT/x0EI2Go75hV9u
 PPijip11Dc253ZlUCAXU03162cXnKFSj1EVK5XtUtxS2pIN+MZ7y5VWQu0h2H8UYmE+nBc
 4n9VXMHEffOFryj6gn6a35C02zjKwDh10S3CerKXc1FGxE1EoKKwe4Llqwz9+gsK2MbSnS
 XG1hD5WG/7cxF22tSx0iz/RkjXrahWnKmbKsRDZyG7LZWdPsUQPt5OxOYUAD+w9v4wOykO
 kz0yqNxNFchPyHzGJLKbk0PQ37QN3hNTiWFnPpROXGNoMQKPX78BhEHkL+mFezD1/2E/YS
 Hypc1ZzlWU0Tw6DeWascOGwnOUl0MGMrfVvC87KvXe4ZwoZG9QTJykfaoYdnHYyuBF5a5b
 AySshG8B8Z8C88buw5q9VGzylGcuhoT59gvmY04f/qFZpWxeIYP4lzdNfUmm5fCJaZl4K4
 +32QycpPxZ/Fi6rhay8Lm4XtPF3TtfXHG+IXiaDPtpyosuU89eufXANPrFwuS2fyZsxot0
 /SWC6VfVLJ9Sf245ApZORyFfk6C2x/EcOrGTnMI0+ivwGpm42TafjTa21G4MP3t7NT/45r
 fNGCgca9KcmTbAxlWILd0p7l260DEImZqK9ZqIxkmGwZIws5jhGUucZoBW0upRoR6jX3SM
 dbwJCGHkRyRkR0iU6xH17aBwaojlm7prw5kOHtXPFIg9qv8YBPX+hW2GGsi+eT+fCxM8CV
 247y5hmFzUNAaKy0Omkh+Vkf76dew5l1e4irkmWPariY9XoBquPoGU9xYJKCJk1TIRd+ag
 859w9C5e4yR8DX7JPLwFqYtM4TtdYJgiVsgw8=
Subject: [Buildroot] [PATCH] package/libopenrve: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Dingyi Wang via buildroot <buildroot@buildroot.org>
Reply-To: Dingyi Wang <eddywang99@icloud.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libopenrve is a C11 userspace library for the Rockchip RV1106 and
RV1103 RVE image accelerator. Applications can use glibc, musl or
uClibc-ng without depending on the vendor's uClibc binaries.

The library supports all 22 known RV1106 RVE hardware opcodes.
All 22 were tested on an RV1106G2 with v0.2.0. The driver code is
unchanged in v0.2.1.

Use the CMake package infrastructure to follow the selected library
type. Install headers, CMake targets and pkg-config metadata in
staging. Leave tools and examples out of the target image.

https://github.com/Eddddddddy/libopenrve

Signed-off-by: Dingyi Wang <eddywang99@icloud.com>
---
Buildroot fetched the release tarball from GitHub with an empty
package download cache and verified its SHA-256 and license hash.

Tested against Buildroot master b13b064aaa1d on ARMv7 Cortex-A7
using the Bootlin 2026.08-1 stable hard-float toolchains. All eight
test-pkg configurations passed build, legal-info and show-info checks.

  glibc       shared, shared + static
  musl        shared, static, shared + static
  uClibc-ng   shared, static, shared + static

All 21 installed CMake and pkg-config client tests passed under
qemu-arm. The library's offline test suite passed on each libc
(22 tests per toolchain). make check-package reported no warnings.

RV1106G2 hardware measurements (v0.2.0)
https://github.com/Eddddddddy/libopenrve/blob/v0.2.0/docs/v0.2-hardware.md

 DEVELOPERS                         |  3 +++
 package/Config.in                  |  1 +
 package/libopenrve/Config.in       | 15 +++++++++++++++
 package/libopenrve/libopenrve.hash |  3 +++
 package/libopenrve/libopenrve.mk   | 18 ++++++++++++++++++
 5 files changed, 40 insertions(+)
 create mode 100644 package/libopenrve/Config.in
 create mode 100644 package/libopenrve/libopenrve.hash
 create mode 100644 package/libopenrve/libopenrve.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index ef390db7..f93e3efb 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -918,6 +918,9 @@ N:	Dimitrios Siganos <dimitris@siganos.org>
 F:	package/bvi/
 F:	package/wireless-regdb/
 
+N:	Dingyi Wang <eddywang99@icloud.com>
+F:	package/libopenrve/
+
 N:	Dinh Nguyen <dinguyen@kernel.org>
 F:	board/altera/
 F:	configs/socfpga_agilex5_vendor_defconfig
diff --git a/package/Config.in b/package/Config.in
index 143b0f31..ffbc8f64 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1813,6 +1813,7 @@ menu "Graphics"
 	source "package/libliftoff/Config.in"
 	source "package/libmediaart/Config.in"
 	source "package/libmng/Config.in"
+	source "package/libopenrve/Config.in"
 	source "package/libpng/Config.in"
 	source "package/libqrencode/Config.in"
 	source "package/libraw/Config.in"
diff --git a/package/libopenrve/Config.in b/package/libopenrve/Config.in
new file mode 100644
index 00000000..58499825
--- /dev/null
+++ b/package/libopenrve/Config.in
@@ -0,0 +1,15 @@
+config BR2_PACKAGE_LIBOPENRVE
+	bool "libopenrve"
+	depends on BR2_arm && BR2_ARM_CPU_ARMV7A
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	help
+	  C11 userspace library for the Rockchip RV1106 and RV1103
+	  RVE image accelerator. It needs a compatible RVE driver and
+	  a CMA DMA heap with physical address queries and partial
+	  cache synchronization.
+
+	  https://github.com/Eddddddddy/libopenrve
+
+comment "libopenrve needs a toolchain w/ threads"
+	depends on BR2_arm && BR2_ARM_CPU_ARMV7A
+	depends on !BR2_TOOLCHAIN_HAS_THREADS
diff --git a/package/libopenrve/libopenrve.hash b/package/libopenrve/libopenrve.hash
new file mode 100644
index 00000000..ca508f68
--- /dev/null
+++ b/package/libopenrve/libopenrve.hash
@@ -0,0 +1,3 @@
+# Locally computed
+sha256  ac97ff87d9a958fbf564286477e804cea51122900ef90652c7892491e608ce7b  libopenrve-0.2.1.tar.gz
+sha256  d28d1a6c798d43243b4d3f3a9b9fc9dfe2bfd535c2cf3badd834da436fa24587  LICENSE
diff --git a/package/libopenrve/libopenrve.mk b/package/libopenrve/libopenrve.mk
new file mode 100644
index 00000000..e689761f
--- /dev/null
+++ b/package/libopenrve/libopenrve.mk
@@ -0,0 +1,18 @@
+################################################################################
+#
+# libopenrve
+#
+################################################################################
+
+LIBOPENRVE_VERSION = 0.2.1
+LIBOPENRVE_SITE = https://github.com/Eddddddddy/libopenrve/releases/download/v$(LIBOPENRVE_VERSION)
+LIBOPENRVE_LICENSE = MIT
+LIBOPENRVE_LICENSE_FILES = LICENSE
+LIBOPENRVE_INSTALL_STAGING = YES
+LIBOPENRVE_CONF_OPTS = \
+	-DOPENRVE_BUILD_SHARED=$(if $(BR2_STATIC_LIBS),OFF,ON) \
+	-DOPENRVE_BUILD_STATIC=$(if $(BR2_SHARED_LIBS),OFF,ON) \
+	-DOPENRVE_BUILD_TOOLS=OFF \
+	-DOPENRVE_BUILD_EXAMPLES=OFF
+
+$(eval $(cmake-package))


_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
