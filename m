Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DDE606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mRrQY4E3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=D3BK+bTN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5933580F27;
	Sun, 13 Dec 2026 22:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LjKI-GOa-gIr; Sun, 13 Dec 2026 22:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD48F80E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199447;
	b=bsgJ6aXNf9b/cOzLakm2Dh9iR1tYHGnjo+oAcuMYEHJfiaL5xH+4/NRUzE/2aDqTEJ9B
	 QPoAJY2XhhVvmGBHje3siWFN7Zd+QMdPzAOLzpTMKerQp/lipejMX5s2ousDs5f6OYGkh
	 NXSi2hUszgpBSupwvpjd9/K4FIGkht4iJk+g4NX1FZAs61SSNjnOJ4xBA5zj5giCqYRDz
	 m3Nv049j6r0W36R5CpxmueujFqW1BArQ6o6CZHf9v7mU9tmoNQsgIymJn9g8FaLXJyEql
	 t3cFE3diVvquAn4+QwvI/asYZZwSPVPGxEH3chErwi7sQvQqlLNmNmPd2zIoeKgyhsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OwCz+/XKYsKPm96+iZiJ7wl+YMzn9HKsEwckFIj3M9c=;
	b=tcBKkfCqo+EkOYjJ0l2aIk+eWWtnasvNDQlasww/XuisJbMXiy6p+Vq5GLC8zFrcGYln
	 vCLlzm/dfyJFn10fYCK7L7ulOsOPM4JePtdutUw51QSm1SPIqvPy2W2Yk4OdCVB0l1IRk
	 oeJWvIq0yYa/5PXBH2XZP1rvqGl/QornUc0O4r7NjkW9U8qIqcY8abvxf09Omqr0tuv+k
	 MggfeXuJqDiZ1BA3I8/QfUUjjuTfoxAc+Y3T7395rxcqvx07nSyVTz8Z845xHpZHNoCks
	 PrkUynEVBNdego4qHkkIf8IQX2ehZNUB2roJGxudy95Z5jfLc9c85krWRkFFMkJKsMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=D3BK+bTN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199447;
	bh=OwCz+/XKYsKPm96+iZiJ7wl+YMzn9HKsEwckFIj3M9c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mRrQY4E3B4zClU2SX9SuwDDh92tAg0Hpwd+mt0T6IOk6SSqC9F3ueNEHjYwrBEWWO
	 2Jpp6RxuiRnCJUA/1EcdB+bijsywPpMp9DC7j19nkToZRYW85pfC0dVFamvMoXk8pQ
	 N9qpU7Lw/ciBQUokeJpr7/ctM2DGFn+GR+wFMiOYRgFfe5JcP4xwDLaiM32G70alpq
	 IC4SUpJAv9vqZbb8IyowSBCe8ABLsmlmdYiEKmpPt5UtRy0/ry4CXOa+l+/C96mWGa
	 tekbVn243gPOzzRQFXwoHrwYHTOQynoevosHpLdqNAtk93rILm/ssVbDI6k1AobFTW
	 wbM5aKCWtbnGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD48F80E86;
	Sun, 13 Dec 2026 22:04:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7576D364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5B25380F36
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkzYbXXrFBZ9 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D89B80E86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=D3BK+bTN
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9D89B80E86
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:00 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfixYDUsW41bcrfjxfQgH; Sun, 13 Dec 2026 23:03:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199439; bh=5tY0cbw89qGLeHpYHjyEuOrValNsABEbyP8xJo/w12I=;
 h=From:To:Subject:Date:MIME-Version;
 b=D3BK+bTNtHYByGh9xvUimNHvYWalXyXpiwW4WJgoa0xDn13sI4P4T8nteuN3P2BV5
 zBUF+ybHZDxE8Vizqu595775140h+qFq5ilXBL6b2LE3vThehMZytoc75yEXK87/gJ
 xQlzoNiIIAK3hwG1b0gSfk4X1mjZO3CVI5PD8VQtPV4qNq2CiPQ65owUJPkMHkCfdw
 dfBSyeGTfRfTQXLzEzcUZBdjDUSTGfTzqa9u68JIUDhTG3RdmW83sxYbiJ5O6Nj9l4
 NoiyFYMsWJg9fHQseWEB/5MKj6C9cmP5DOr2GGMhA5no7IGg4mpRO9W2mmKsfxtpeF
 bNCyQDdT4BwKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:57 +0100
Message-ID: <1bc56dbbff49978d209cb8f68ec8f2e523c9cfbb.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH/q6bIgJtWtflaS0mNOUg4ZVkchpsaSaS3K+wnR9LZz2vyc59C/fVrMcEYAYtWdthA6nxUeM46O4M/UC9Fzu3ajlzulM+nVljoBeyyhYYo0XQZM1uWs
 bxq/XpjQsQt5fM3jQbkOByR0BxhOhkyF76ecFXDZ7j3K+y8wgf+9aOd8MfMm6X4NXmzBRtXifkZYvTX/EmKvUKwhcfW+WB/hVXZoBaQEv2UuoGHKAjiTztc0
 ByHeRYrEY9/WPs8mucyFHstKbuiFaxzCRHRm37KoVOJ8ZB6DW9MDcip+34/cbbC6f61g0KEBM50rT8aH5DfDV7whLVQ9+uSSVCGSCEXKUFU=
Subject: [Buildroot] [PATCH v7 13/17] package/dotnet/avalonia-bin: new
 package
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avalonia is a cross-platform UI framework for .NET. On embedded Linux,
the applications draw with Skia on the framebuffer.

Avalonia is a set of NuGet packages, that the applications include
when they are built. This package downloads the pre-built NuGet
packages needed to build an application for the framebuffer, and
installs them in the staging directory, to be used as offline package
source with host-dotnet-sdk-bin. The NuGet packages are checked with
the SHA-512 hashes published by nuget.org.

The pre-built Skia and HarfBuzz libraries for musl are built on Alpine
Linux, so they need the C library under its Alpine name: add a symlink.

Also add an avalonia virtual package, so that a variant built from
source can be added later, like for dotnet-runtime. It holds the
variables shared by the providers: the NuGet packages of Skia and
HarfBuzz, that are always pre-built, and the environment to build the
applications.

The pre-built Avalonia is not available on ARM with musl: it calls
mmap() with an offset of the size of a pointer, while off_t is always
64 bits wide on musl, so it fails with EINVAL. This is fixed upstream
by:
https://github.com/AvaloniaUI/Avalonia/pull/23135

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 package/dotnet/Config.in                      |  1 +
 package/dotnet/avalonia-bin/avalonia-bin.hash | 26 +++++++
 package/dotnet/avalonia-bin/avalonia-bin.mk   | 51 ++++++++++++++
 package/dotnet/avalonia/Config.in             | 53 ++++++++++++++
 package/dotnet/avalonia/avalonia.mk           | 70 +++++++++++++++++++
 5 files changed, 201 insertions(+)
 create mode 100644 package/dotnet/avalonia-bin/avalonia-bin.hash
 create mode 100644 package/dotnet/avalonia-bin/avalonia-bin.mk
 create mode 100644 package/dotnet/avalonia/Config.in
 create mode 100644 package/dotnet/avalonia/avalonia.mk

diff --git a/package/dotnet/Config.in b/package/dotnet/Config.in
index 4e2ac93c9d..58ba5cf980 100644
--- a/package/dotnet/Config.in
+++ b/package/dotnet/Config.in
@@ -1,2 +1,3 @@
 source "package/dotnet/dotnet-runtime/Config.in"
 source "package/dotnet/aspnetcore-runtime/Config.in"
+source "package/dotnet/avalonia/Config.in"
diff --git a/package/dotnet/avalonia-bin/avalonia-bin.hash b/package/dotnet/avalonia-bin/avalonia-bin.hash
new file mode 100644
index 0000000000..f58fab2c29
--- /dev/null
+++ b/package/dotnet/avalonia-bin/avalonia-bin.hash
@@ -0,0 +1,26 @@
+# Locally computed
+sha256  213814d306090074d234d760239ff0f67eb9b8d20eefb4d5631bb39dbe0b769b  licence.md
+sha256  89101e35a8c66fd4d6dffc1763259161d35cb564c169714ec227a768c89f2938  LICENSE.txt
+sha256  21504c46c4c58aa64c1055bd2dcbc5f9a136b4b8c412ed3cc6740e22c5b127f5  THIRD-PARTY-NOTICES.txt
+
+# From nuget.org: packageHash of the catalog entry of each package,
+# https://api.nuget.org/v3/registration5-gz-semver2/<id>/<version>.json
+sha512  d36e7d5523c337495b409bb0c557cc9f6c376e702d4758ef724cfebb44d5e69bfe79979b1924a09c23599045d7d9709a9fd39a439bea653d03c7ecb5a230d0cc  avalonia.12.2.1.nupkg
+sha512  4e509cf39b24557e226e181f5823bdecc9a48b927c16c4ae96e670a2f84a79d08a32dbc4e216aa2a2ecd0124e85466b8b5f540a81371356ca6c06dc56d403a50  avalonia.buildservices.12.0.0.nupkg
+sha512  5da603726aef62f7336170d9c5991d4ca0a8d1dddd04f612bb01acf24e1046a772b2515a3908b5df33e321bce83198be9e1f573f131106d47351237c00db6d6c  avalonia.fonts.inter.12.2.1.nupkg
+sha512  074e6a688c2a954c13d234ac1a1e97780c7830f73b05af2e96d725bd49676e60298cd4ba2b2b70ab3189f6c425923a64897db5e80e475515e31ed182165985b7  avalonia.harfbuzz.12.2.1.nupkg
+sha512  6c0b80d397d7aab5c6b44a71e6227fc94915488e4c36c5a22ba9864634d06c64f7cc49bc08d10abfd9072ccf63e8ee935417ce37a660dcb0ca9eb96843ac7a83  avalonia.linuxframebuffer.12.2.1.nupkg
+sha512  0a8d53892e1403a6bc3dc489922a3d54e6157f4ab6d2a8ca9c2904fef5a131ca25af7a216826f6b0191c08c76a142daacfdf4b3f0e726ec6e881f734632ebf4f  avalonia.remote.protocol.12.2.1.nupkg
+sha512  1c176ba917076c9f8c25687919666107fe0de2f0a4d00b5b45982196dc45c12fa3687739c428292de60a96fd7795bef570c38ce7ca8ec74dd982aec1c6783664  avalonia.skia.12.2.1.nupkg
+sha512  d2d55b4f1a58db4566e882d0cb25ce40e5b2661f2df107630be48843b9cd5fec6b1b74b8522b9008833e9bd6c897451a37adfe74debf1279515dae3b72180791  avalonia.themes.fluent.12.2.1.nupkg
+sha512  8493b36e88beedfc80e12f13e3b986fb1e5560c4c8df86e672c1cad24a623fa36adc9a1a82f566fda3784f7a2d58975d10273ea65b7bcb119afc126b11a452c8  harfbuzzsharp.8.3.1.3.nupkg
+sha512  c413a4244f1fcf0caddd8e039f7e96324cee45ec0970aae23fc324bf40a8808c5fcf9e2b386be5a920f95e37cc2ee03a68d3dd7092fb9091c155e52a729ac8d7  harfbuzzsharp.nativeassets.linux.8.3.1.3.nupkg
+sha512  64222e104f945cc284c08fd98feaa4dbb355b92990eb77858d4179ab6ea112d1e6a127198075e9274745044fd41e99f691c4c68a138ddfd438c5ebdbb0571602  harfbuzzsharp.nativeassets.macos.8.3.1.3.nupkg
+sha512  a7991dc993e42ef2e10785d41193cdd731c03c135e8db4c09cb493a3d364a634a07f47ab035cb63ada41e643ff089cd461f1ab5844402f4cd30eecd3ad68b200  harfbuzzsharp.nativeassets.webassembly.8.3.1.3.nupkg
+sha512  156ab246a79aeb509672b10c109a1fa29e59b3ad1eb9713ac331e2f11b6bac4b7a96bcb765a8e2da4d3f59bb54d5b648e870aeae4d22543baca28b17cb046fcf  harfbuzzsharp.nativeassets.win32.8.3.1.3.nupkg
+sha512  9f257d7c1ba02074d9cbbee163f5bdaf8e400ea69c71067be9ea2b128cc6cd1e76655d298038b6219c3a0c9831b4f6fe14e3c704440f42f1b9c7b60acd5318d5  microcom.runtime.0.11.7.nupkg
+sha512  712925fbacdfbd34c5d7c06bce5b2ae19c5062dcf4000aa57ec2c446b4b6cd6827c58153027e1c6090ec264f0997b347f4459995c88c21db094c4d9240ca95a5  skiasharp.3.119.4.nupkg
+sha512  f839cc35826b865ad45180427a16e2d7797be838192335aafcf3dcfda8b110ca04d7cf1aebf5f300c4adbf875454638d476fe8c44e9b32b388562bde0d558f72  skiasharp.nativeassets.linux.3.119.4.nupkg
+sha512  518871337537a3fa204530d70265b8fdcc81be29de8c8871b6a20526982372cc4f56e218e552e0c6cf3778fb8e05f341bbbb7f59e85317ec3810be6c7620640e  skiasharp.nativeassets.macos.3.119.4.nupkg
+sha512  7290a28edd9634635ad098cf839498d1ad5d437ef3ab66b22b6f4cb2616403d2e3d057bf0dc3d9653bce4133b49a3396f493db4da350ff8b8c1c115dd56e2851  skiasharp.nativeassets.webassembly.3.119.4.nupkg
+sha512  445bfd7c9305522e385110a672a43f15acbfb36b5c985c5af540db534f99ceb3a7ddf933a20587ee0527b14edf1b19cb9b167e781bea275ca2b3b77d9a0259cf  skiasharp.nativeassets.win32.3.119.4.nupkg
diff --git a/package/dotnet/avalonia-bin/avalonia-bin.mk b/package/dotnet/avalonia-bin/avalonia-bin.mk
new file mode 100644
index 0000000000..a1770fff59
--- /dev/null
+++ b/package/dotnet/avalonia-bin/avalonia-bin.mk
@@ -0,0 +1,51 @@
+################################################################################
+#
+# avalonia-bin
+#
+################################################################################
+
+AVALONIA_BIN_VERSION = 12.2.1
+AVALONIA_BIN_SITE = $(AVALONIA_NUGET_SITE)/avalonia/$(AVALONIA_BIN_VERSION)
+AVALONIA_BIN_SOURCE = avalonia.$(AVALONIA_BIN_VERSION).nupkg
+AVALONIA_BIN_LICENSE = MIT, BSD-3-Clause (Skia), Old-MIT (HarfBuzz), \
+	OFL-1.1 (Inter font), others
+AVALONIA_BIN_LICENSE_FILES = licence.md LICENSE.txt THIRD-PARTY-NOTICES.txt
+AVALONIA_BIN_INSTALL_STAGING = YES
+AVALONIA_BIN_PROVIDES = avalonia
+
+# The NuGet packages of Avalonia needed to build an application, in
+# addition to avalonia itself, as name/version
+AVALONIA_BIN_NUGET_PACKAGES = \
+	avalonia.fonts.inter/$(AVALONIA_BIN_VERSION) \
+	avalonia.harfbuzz/$(AVALONIA_BIN_VERSION) \
+	avalonia.linuxframebuffer/$(AVALONIA_BIN_VERSION) \
+	avalonia.remote.protocol/$(AVALONIA_BIN_VERSION) \
+	avalonia.skia/$(AVALONIA_BIN_VERSION) \
+	avalonia.themes.fluent/$(AVALONIA_BIN_VERSION) \
+	$(AVALONIA_RUNTIME_NUGET_PACKAGES)
+
+AVALONIA_BIN_EXTRA_DOWNLOADS = \
+	$(call AVALONIA_NUGET_URLS,$(AVALONIA_BIN_NUGET_PACKAGES)) \
+	https://raw.githubusercontent.com/AvaloniaUI/Avalonia/$(AVALONIA_BIN_VERSION)/licence.md
+
+# The NuGet packages are used as they are, only the license files are
+# extracted.
+define AVALONIA_BIN_EXTRACT_CMDS
+	cp $(AVALONIA_BIN_DL_DIR)/licence.md $(@D)/
+	$(call AVALONIA_EXTRACT_SKIASHARP_LICENSES,AVALONIA_BIN)
+endef
+
+define AVALONIA_BIN_INSTALL_STAGING_CMDS
+	mkdir -p $(STAGING_DIR)/usr/share/dotnet/nuget
+	$(foreach f,$(AVALONIA_BIN_SOURCE) \
+		$(call AVALONIA_NUGET_FILES,$(AVALONIA_BIN_NUGET_PACKAGES)),\
+		$(INSTALL) -m 0644 $(AVALONIA_BIN_DL_DIR)/$(f) \
+			$(STAGING_DIR)/usr/share/dotnet/nuget/$(f)
+	)
+endef
+
+define AVALONIA_BIN_INSTALL_TARGET_CMDS
+	$(AVALONIA_INSTALL_MUSL_LIBC_LINK)
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/avalonia/Config.in b/package/dotnet/avalonia/Config.in
new file mode 100644
index 0000000000..39e3d35df9
--- /dev/null
+++ b/package/dotnet/avalonia/Config.in
@@ -0,0 +1,53 @@
+config BR2_PACKAGE_AVALONIA
+	bool "avalonia"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME
+	depends on BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
+	# mmap() offset of the wrong size on 32-bit musl, fixed by
+	# https://github.com/AvaloniaUI/Avalonia/pull/23135
+	depends on !(BR2_arm && BR2_TOOLCHAIN_USES_MUSL)
+	select BR2_PACKAGE_FONTCONFIG # libSkiaSharp.so
+	help
+	  Avalonia is a cross-platform UI framework for .NET. On
+	  embedded Linux, applications draw with Skia directly on the
+	  framebuffer (Avalonia.LinuxFramebuffer), without a window
+	  system.
+
+	  Avalonia is a set of NuGet packages, that the applications
+	  include when they are built. This package provides the NuGet
+	  packages needed to build an application for the framebuffer
+	  with the Fluent theme and the Inter font, and installs them in
+	  $(STAGING_DIR)/usr/share/dotnet/nuget, to be used as offline
+	  package source by the packages of the applications, built
+	  with host-dotnet-sdk-bin. They must use
+	  $(AVALONIA_DOTNET_ENV), that disables the build telemetry of
+	  Avalonia.
+
+	  The applications must be published for the RID of the target
+	  ($(DOTNET_RID)), so that they include the pre-built Skia and
+	  HarfBuzz libraries (libSkiaSharp.so, libHarfBuzzSharp.so) for
+	  the target. As there are no system fonts, they should set the
+	  Inter font as default font. The default input backend uses
+	  libinput (BR2_PACKAGE_LIBINPUT), the evdev one libevdev.
+
+	  https://avaloniaui.net/
+
+if BR2_PACKAGE_AVALONIA
+
+# The pre-built NuGet packages are the only provider
+config BR2_PACKAGE_AVALONIA_BIN
+	bool
+	default y
+	select BR2_PACKAGE_HAS_AVALONIA
+
+config BR2_PACKAGE_HAS_AVALONIA
+	bool
+
+config BR2_PACKAGE_PROVIDES_AVALONIA
+	string
+	default "avalonia-bin" if BR2_PACKAGE_AVALONIA_BIN
+
+endif
+
+comment "avalonia needs a glibc toolchain on ARM"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME
+	depends on BR2_arm && BR2_TOOLCHAIN_USES_MUSL
diff --git a/package/dotnet/avalonia/avalonia.mk b/package/dotnet/avalonia/avalonia.mk
new file mode 100644
index 0000000000..20bde64d41
--- /dev/null
+++ b/package/dotnet/avalonia/avalonia.mk
@@ -0,0 +1,70 @@
+################################################################################
+#
+# avalonia
+#
+################################################################################
+
+# The variables below are shared by the providers, and only used in
+# their recipes and download lists, that are expanded after this file
+# is parsed.
+
+AVALONIA_NUGET_SITE = https://api.nuget.org/v3-flatcontainer
+
+AVALONIA_HARFBUZZSHARP_VERSION = 8.3.1.3
+AVALONIA_SKIASHARP_VERSION = 3.119.4
+
+# Pre-built NuGet packages needed to build an application, as
+# name/version, in addition to the ones of Avalonia itself, for all the
+# providers. SkiaSharp and HarfBuzzSharp always need the native assets
+# for macOS, Windows and WebAssembly, even if they are not used.
+AVALONIA_RUNTIME_NUGET_PACKAGES = \
+	avalonia.buildservices/12.0.0 \
+	harfbuzzsharp/$(AVALONIA_HARFBUZZSHARP_VERSION) \
+	harfbuzzsharp.nativeassets.linux/$(AVALONIA_HARFBUZZSHARP_VERSION) \
+	harfbuzzsharp.nativeassets.macos/$(AVALONIA_HARFBUZZSHARP_VERSION) \
+	harfbuzzsharp.nativeassets.webassembly/$(AVALONIA_HARFBUZZSHARP_VERSION) \
+	harfbuzzsharp.nativeassets.win32/$(AVALONIA_HARFBUZZSHARP_VERSION) \
+	microcom.runtime/0.11.7 \
+	skiasharp/$(AVALONIA_SKIASHARP_VERSION) \
+	skiasharp.nativeassets.linux/$(AVALONIA_SKIASHARP_VERSION) \
+	skiasharp.nativeassets.macos/$(AVALONIA_SKIASHARP_VERSION) \
+	skiasharp.nativeassets.webassembly/$(AVALONIA_SKIASHARP_VERSION) \
+	skiasharp.nativeassets.win32/$(AVALONIA_SKIASHARP_VERSION)
+
+# $(1): NuGet packages, as name/version
+AVALONIA_NUGET_FILES = $(foreach p,$(1),$(subst /,.,$(p)).nupkg)
+AVALONIA_NUGET_URLS = \
+	$(foreach p,$(1),$(AVALONIA_NUGET_SITE)/$(p)/$(subst /,.,$(p)).nupkg)
+
+# The license files of the pre-built Skia and HarfBuzz libraries, from
+# the SkiaSharp package. $(1): package prefix
+define AVALONIA_EXTRACT_SKIASHARP_LICENSES
+	unzip -q -o -d $(@D) \
+		$($(1)_DL_DIR)/skiasharp.nativeassets.linux.$(AVALONIA_SKIASHARP_VERSION).nupkg \
+		LICENSE.txt THIRD-PARTY-NOTICES.txt
+endef
+
+# Environment to build the applications: the build telemetry of
+# Avalonia (Avalonia.BuildServices) must not try to use the network.
+AVALONIA_DOTNET_ENV = \
+	$(HOST_DOTNET_SDK_BIN_ENV) \
+	AVALONIA_TELEMETRY_OPTOUT=1
+
+# The musl variants of libSkiaSharp.so are built on Alpine Linux, and
+# need the C library under its Alpine name.
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+ifeq ($(BR2_aarch64),y)
+AVALONIA_MUSL_ARCH = aarch64
+else ifeq ($(BR2_arm),y)
+AVALONIA_MUSL_ARCH = armv7
+else ifeq ($(BR2_x86_64),y)
+AVALONIA_MUSL_ARCH = x86_64
+else
+AVALONIA_MUSL_ARCH = $(BR2_ARCH)
+endif
+define AVALONIA_INSTALL_MUSL_LIBC_LINK
+	ln -sf libc.so $(TARGET_DIR)/lib/libc.musl-$(AVALONIA_MUSL_ARCH).so.1
+endef
+endif
+
+$(eval $(virtual-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
