Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6EC606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UWl6KHJs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nld33Z+i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53704411CF;
	Sat, 19 Dec 2026 10:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r1ldwgHGaCS5; Sat, 19 Dec 2026 10:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95D4A41246
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676123;
	b=qNy9RjKZOiUjy1s/6e5ABtuAC024Z39bOUzkthvWKJXi72RR5XhKuHfOlA113ub7T/wm
	 GnNfyl4NBwz9sMnh1UvFq5wwYyYHEs7PWtPgDCy7kBforcEmt0XdahjTrfHEIet+gjX1O
	 k6HOJa+mGvGXUEnSTLLk0q1hlmSewjHJBN40UwhErFJqLYxV1DlcQDdl7JsuCBCoD015s
	 MHjdk9NKzy/92+hdvMQ0OuGmY4Z+rn/va9kRM1aZCKp2735jSZpJoyao9nSTxDqUh+63p
	 gDyQiHqkaPWebrSuHlFJqNticlvXkpRgNDlvlIkT4U5RMY2AEGQhQ44bCzfI88xWzxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VVjZohHrJKWpuIecqARIRQ7apdggIt7G1xwToaHvOwo=;
	b=HsPHYu0Hn+RxG54nJu/w3vAAur6RCbyEmczKRX0KEetfnSbOG+kXDggG658o0+Q1wcMz
	 LCLy5GsVRsRWpgCNXJQanCb4umPny2oEGXKcJma+tq7uwMYznpfOENAhix13+6c4YgxhI
	 Ok8bT52m3BSu5QeQAMFDZFioE8GEpZiktas3BVs9uvN6K3NdNjYiP1d10t3xKng+4u7+X
	 qiXM8g5xCxL8b7JEMnRjXvGvb1SlWUsVTG7PakwsNlGdgTW7NN3/0QC2VjOZ6uGLTpv63
	 LXbvwOAjJGIMJrpVemADO0i0TOI7JOv5tzZG30qvn8BRkXdPbf2c35R916Hud7U53iQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676123;
	bh=VVjZohHrJKWpuIecqARIRQ7apdggIt7G1xwToaHvOwo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UWl6KHJsD3RQyiLX4eNuIXyBK3kaHppDrZfH/Q39A4o7dBbBib6e6EaQY9e29grc6
	 cXbt3MyBbvvCuO4h5pLuKtlcgl9YDPfcmvafFj+SzQrs7mnYcEdL1GGxvL1fgOIiGU
	 Ww3pwHL+nZD6DugYJOYrtvubLQ9/R/IA1V+uWT+9ATdG2S68BLjBQMASUZpB8LJi8y
	 0cRTPwWl7o1xtO3K+zfbgjkdfhGlsmiwd44gpLpuNziN8oOLRwmhtqnbiRQdtPqrg0
	 +vHf3//unn61Ue74DrIViognlr5SAd6VV3icVWdm8n1IDO+TequmI0oLqGe/yQJG0Y
	 JGnJktNUBl9gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95D4A41246;
	Sat, 19 Dec 2026 10:28:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CB02E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EB918207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7JpHyhhF3KYr for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5948B82123
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nld33Z+i
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5948B82123
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfmxMsez; Sat, 19 Dec 2026 11:28:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676099; bh=kqn16KQc4Ekt/Oc2RxWXRN3JMjo3tqH+lHhXT2zMWz0=;
 h=From:To:Subject:Date:MIME-Version;
 b=nld33Z+iouQWmi6UuQWJvfQcqVarKi36igX7yq2RKnpcZu7Y7y0wgvKn8+kHv8+Ao
 S3S3//CZjqjN4jqG5IsR4QN7BjagEfkf3mfHvRfoRsPkpxh30RgbvQ3tTS9LysehPA
 +E2m2f6U0uad9JC4Cf3tq8TlH8TU2Up/OLrt0A6Z4ybpWRiy4pRgkd0dWFdvc3mYcL
 dl/oRYBfzrE861mubDVD/i8o6/gVTWMphJfawFF5Kxstbumb4mxU58kXPwcMi5dyrC
 PSIu54mxZnPgNQlL16EoX1Qfav0aVap2H+dDz/Ankyi379AawYuRxeSGj/oEvL8Ppi
 hoBVlLxxaNc8g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:28:05 +0100
Message-ID: <6c6b6446279bf0d64414115dcfe29aa4ab38a0bb.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPak2frqlzU4ON1m364onsj5X1SSXAZiVTRk7XEQTNUYc/FoiqbieLWgK0IdZD3enU8HPRM2ZIIEZGOPhSMcD68g5wVF+xz0t8+ZPQiRsErrViKgAnKQ
 sJjfVi3mfE5mKywN38cO6pLgT79xGwSEJeOBWHu5qFnMixxOAy6ActMZxDCxXyc0eGVu/J31bd8r2jYlnEibEoTclzxX9bXhY49Sf8Rf3MS8BKYddkvPWGv/
 f6zoIihxAUU9gZyF19abrfvMQLAIyve8iiQt3QyYZR0=
Subject: [Buildroot] [PATCH 15/15] package/sane-backends: add optional
 libgphoto2 dependency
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

The gphoto2 backend is enabled if libgphoto2 is found, but the dependency
is missing. So whether it's built or not depends on the build order, and
it's never built with BR2_PER_PACKAGE_DIRECTORIES=y.

Add the dependency on libgphoto2 and disable the backend explicitly when
libgphoto2 or jpeg is not enabled, since it needs both.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sane-backends/Config.in        | 4 ++--
 package/sane-backends/sane-backends.mk | 8 ++++++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/package/sane-backends/Config.in b/package/sane-backends/Config.in
index 48ae9f79a2..f8b4b2e888 100644
--- a/package/sane-backends/Config.in
+++ b/package/sane-backends/Config.in
@@ -8,8 +8,8 @@ config BR2_PACKAGE_SANE_BACKENDS
 	  http://www.sane-project.org
 
 	  Backends are included automatically based on the libraries
-	  that have been selected: libusb, jpeg, tiff, avahi (with
-	  dbus and libglib2), and netsnmp.
+	  that have been selected: libusb, jpeg, tiff, libgphoto2 (with
+	  jpeg), avahi (with dbus and libglib2), and netsnmp.
 
 comment "sane-backends needs a toolchain w/ dynamic library"
 	depends on BR2_USE_MMU
diff --git a/package/sane-backends/sane-backends.mk b/package/sane-backends/sane-backends.mk
index f2ff59d80b..630a819e12 100644
--- a/package/sane-backends/sane-backends.mk
+++ b/package/sane-backends/sane-backends.mk
@@ -35,6 +35,14 @@ ifeq ($(BR2_PACKAGE_JPEG),y)
 SANE_BACKENDS_DEPENDENCIES += jpeg
 endif
 
+# The gphoto2 backend also needs jpeg
+ifeq ($(BR2_PACKAGE_JPEG)$(BR2_PACKAGE_LIBGPHOTO2),yy)
+SANE_BACKENDS_DEPENDENCIES += host-pkgconf libgphoto2
+SANE_BACKENDS_CONF_OPTS += --with-gphoto2
+else
+SANE_BACKENDS_CONF_OPTS += --without-gphoto2
+endif
+
 ifeq ($(BR2_PACKAGE_TIFF),y)
 SANE_BACKENDS_DEPENDENCIES += tiff
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
