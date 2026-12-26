Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=foEvC4iX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DEEF60600;
	Sat, 26 Dec 2026 23:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I-3Z1xP085W2; Sat, 26 Dec 2026 23:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 454806061D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798327456;
	b=kanyf/x02Kck2N5aF0TAwF7J/IktuRvQC0Hy03jmAnU1laPQLa3c147Rc68weIVsMJAa
	 0i703iMhO0HiQgjoklZKflBo03eWnMrTYAYEOH+vsdL1n0/6aZjV4VQZ8vU6h8s5ZyBFg
	 IqkJHbenf9KT1jouQa4Y6UoP5fT1vhvLaViFNQo16kBkCjW7UKYdJmiId0R8N5+5VJNkV
	 xgF9PSosHqmTtxLFEYwH+u9Yf247wj84ZTIi00Tc4CGYuNYoeSGOosVxWgw6ieUsOFOjc
	 lvOl/VGiFiPjUHBuQfuwW9Yr1jZuojyA8JvnjmQWM/K7EU3PRanRy1mBAt0PNzXyhcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798327456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DHHoVH6KktNr/QqMU6YnhypnQ3Ake+X5aHf+naH1bpQ=;
	b=IyOt3C6YKwDq5iJy+GSri+I0T5X3HkMwnGOHhUSPZ5P6loj+Fvu2iv+hSH1aAi6ledi/
	 C6uMNBT7GNRDrpjH7sWPqJlufTqRBDWWEBQcpGzMfYdmCuB6hZi0Eln88bpOvuckXHkhD
	 r51Z2kn8Eg3R312hxBZ53GNt2otpio+twoj+hMuoy7Z3HT4UAAgsfbAzN9304lIKomU61
	 L4FSLma03hBlXn/GC3ZzRV63cT0/uSJgOq9wUY69wQQ/WquyBrg0U2wHGYey6dfh17zAY
	 etS0skCYAxJ8Hw0LfQSiC4Br0oZWFbXqXdJ84BuR3rZQF/aw/3A+zhgQ+ADXgVibIhA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=gmail.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798327456;
	bh=DHHoVH6KktNr/QqMU6YnhypnQ3Ake+X5aHf+naH1bpQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=foEvC4iXIhX6TM4SDe5hDQC5qsFpdtSJi1vA/VxbR9Fylb7bkm8G2I7y20mTY4MSH
	 7QMVvgLNAkBHwqz/dVCJbP+RqAWYBIppHBTrjgCGpSL7k+RkSPQIQABOZMj00jrOS0
	 /XglG3gspSo/DtNpviQNzfu2vpwqreK/Q1VtZaXND1H+12hPB9NBa21YzDIMetQ+rd
	 L7Lic8VSRm/zTAp00XWCJJ4fYx5swckhoFUxAmEyWppLYL7/s+OLPOAOrhBLKAi/Oe
	 jHIWwnU+crDGM2zl2eagxSbJI5tEXK8s6L74bZ8174j+am30oJNYNcCqQgxzieHLlP
	 Yorh73/v1XJYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 454806061D;
	Sat, 26 Dec 2026 23:24:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC88249D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE99A6061D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkUw2jhUOZkx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EEEE160600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=77.87.242.242
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=77.87.242.242;
 helo=harvie.cz; envelope-from=tomas.mudrunka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Received: from harvie.cz (harvie.cz [77.87.242.242])
 by smtp3.osuosl.org (Postfix) with ESMTP id EEEE160600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:24:13 +0000 (UTC)
Received: from anemophobia (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by harvie.cz (Postfix) with ESMTPSA id A9189180164;
 Sun, 27 Dec 2026 00:20:56 +0100 (CET)
From: Tomas Mudrunka <tomas.mudrunka@gmail.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Tomas Mudrunka <tomas.mudrunka@gmail.com>
Date: Sun, 27 Dec 2026 00:20:46 +0100
Message-ID: <20261226232049.348467-4-tomas.mudrunka@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
References: <20261226232049.348467-1-tomas.mudrunka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 3/5] package/hidapi: convert to cmake-package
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_SOFTFAIL,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream considers the autotools build system deprecated and going to
be obsolete, and recommends using CMake instead (see BUILD.autotools.md
and BUILD.md). The CMake build system also allows to select which
backends are built (see the HIDAPI_WITH_* options), and avoids the
need to autoreconf the package.

Both backends (hidraw and libusb) are still built, so the installed
shared libraries (with the same libhidapi-*.so.0 SONAME), headers and
pkg-config files are unchanged; the .pc files are generated from the
same pc/*.pc.in templates.

The LIBS="-liconv" workaround is no longer needed: the libusb backend
uses find_package(Iconv) and links against libiconv when the C library
does not provide iconv.

As usual with cmake-package, only shared libraries are built when
BR2_SHARED_STATIC_LIBS=y, while the autotools build also installed the
static ones. No in-tree package links statically against hidapi in
that configuration.

The hidtest program defaults to ON only for Debug builds; disable it
explicitly so it is never built.

Signed-off-by: Tomas Mudrunka <tomas.mudrunka@gmail.com>
---
 package/hidapi/hidapi.mk | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/package/hidapi/hidapi.mk b/package/hidapi/hidapi.mk
index 7e202f0eb5..4c96a4fbba 100644
--- a/package/hidapi/hidapi.mk
+++ b/package/hidapi/hidapi.mk
@@ -7,16 +7,18 @@
 HIDAPI_VERSION = 0.15.0
 HIDAPI_SITE = $(call github,libusb,hidapi,hidapi-$(HIDAPI_VERSION))
 HIDAPI_INSTALL_STAGING = YES
-# No configure provided, so we need to autoreconf.
-HIDAPI_AUTORECONF = YES
 HIDAPI_LICENSE = GPL-3.0 or BSD-3-Clause or HIDAPI license
 HIDAPI_LICENSE_FILES = LICENSE.txt LICENSE-gpl3.txt LICENSE-bsd.txt LICENSE-orig.txt
 
 HIDAPI_DEPENDENCIES = libusb udev
 
+HIDAPI_CONF_OPTS = \
+	-DHIDAPI_WITH_HIDRAW=ON \
+	-DHIDAPI_WITH_LIBUSB=ON \
+	-DHIDAPI_BUILD_HIDTEST=OFF
+
 ifeq ($(BR2_PACKAGE_LIBICONV),y)
 HIDAPI_DEPENDENCIES += libiconv
-HIDAPI_CONF_ENV += LIBS="-liconv"
 endif
 
-$(eval $(autotools-package))
+$(eval $(cmake-package))
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
