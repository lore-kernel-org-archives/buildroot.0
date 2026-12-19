Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B3F606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PVQwlgio;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=d22cDGBN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BAFB6067A;
	Sat, 19 Dec 2026 15:33:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kXPaS1t1kUSj; Sat, 19 Dec 2026 15:33:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA71C606E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694407;
	b=qiGltMMEQXxy2xmoz7nFpCKuFWXVRIFb7zSeWyRRg4OEjkUf7u7ItIVNaL7X4jDfzDTU
	 5jSFyryL85jv2Cp8rH5C8VPGPJ5CQ7WovErHisGprdssBAO8z2N9hyPqxFzvlyyPgsM8R
	 al3xih9HiQGi+3eV44j0L7Xy523IKazQ3/QL+d3s7Vg79fS9+eoT2yz0FiVLfxKWPt8m0
	 2N30i4HXjjac9z0dIxXTXFzm0PTu7DkqbF/t4wBEOxSjcsvV96jEBbUlWzsiYBg/cptHL
	 hsYZ2BE+9gVOrutlSqWO3WMUQc0iq6P+J1f994qcSkx01UbYA91bVFidE0eKcClI1KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SKejo9K5j7U+i+teHf4AzYh3LsgRAdwRJX4NJHDInTA=;
	b=hxRHTeKZ7g0Maslw3ODCjE0ILKeo9s2emdOp57oNAuNVi2M3cRo9bMuFM4FAWcozM4La
	 /G2Bp5Oo6qVZ+Qy2RKD+oTtlhNM0DL/j3Am80+JLA5bi5oJ9kS6ZcM+WMvZllkA0yxgTr
	 Usca0LYOlD/ZnPX6DFOULuu+N6cQrcCZ8w4jWwDmHbhruqvW1iaozu1f8e1XBcuBxiGRD
	 vWs8H0w2tHmrLfWWW+G2QakUYiOCOLB1CELLSiujRm157ddn3ve8RQ4Jg9qJSSesV3gKv
	 c0jxwfq+5ZRnwVj2+JjaoQ7CmVrS1kgAVjLNR6+6Dr49BJyRm/4gt1Tc49gN8L/YJQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694407;
	bh=SKejo9K5j7U+i+teHf4AzYh3LsgRAdwRJX4NJHDInTA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PVQwlgiouRPwWlbO6K/dOG9MsQSeV0EoYT3vf3Nx1Sg0e07C2iSTNc8Y2NNgu+Z0L
	 Wn94+IP44n9aoVlj1sFzdLHOZD3vQVtlPTqYkDrcxUBA1jD1LbFrN+2uGrodFyz/Rq
	 KfTiB3tBRqE6vyIMGOYz3aB3iqP+T9A2i12IffIvDZ79Rtk+ALiPGOWBBcElOs3LJV
	 X/2c0asDO5dxuZCsb6nmUixsCfCOSb3reffVRk1hznJZtTE70csAaQJ6YW9J25rXhU
	 kzG/VZG5GJVKAz0bJReuUYXSz9IdJGlklUvMm7PY7QxCCWT4TLpXAygDGIlZp9rIMc
	 3B1ByTxq5ep/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA71C606E7;
	Sat, 19 Dec 2026 15:33:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D41F76C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B78E640D1A
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LTi2yWlWXbdS for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F08D640D12
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=d22cDGBN
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F08D640D12
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQexOEhz; Sat, 19 Dec 2026 16:33:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694380; bh=0kab09SqG6sUZa6l3D5lpdhD1jRWgaajQzcSrRgxTuY=;
 h=From:To:Subject:Date:MIME-Version;
 b=d22cDGBNop8N/WrwbRJAWnM6aF2bLxo4/xALV54GQcm4Z33FSRmmUnkGI4IP060eU
 vkV6D6wNYfQoWI/E2WS0XvRf2y8pTLQgMm2Kl2lZwFFNonyQa2v/RPtQPzWjicxiWZ
 ZKMMPVM3ljQS3vV5fVI/HraNzmDIwivVCP/msM4Uor2wXvUuAE6lbj8nDOtBFtV9uh
 exvS8oHrerB48n6BjNgqF5zhR+kMniviJDg/xVWIwp/O6B6wSo6h8XM3X4ies3dJhb
 z00ssygL05SpBprzdMSIO6tA2TJVH77sGNiS4uinLFujbck0K1n1c1v5D2jaWY0MQ/
 bizY72kvI6TYQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:46 +0100
Message-ID: <febdeeb26fa71e628ea28d6edfad0eb8dfd7ba01.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAhenqmI1FDCyu35phdq1IbME4v1TvLa+K0yf2bogPyDy/MEt8r1S7VLHvYxVl6JmLsudUi2zdg9bt+yig495gKx0xWAokqe2KP4yFlKGu3HLk+fFKtO
 vqzpIWtiQ3FiNsp/Cr5mLukoU2BNUNa1awlxRMX7pqYL5Ez0CHdPsYh1fsK48flBbijCHmGWIJLQsZSsUt0juNnBLT2sU5fvl9GPeXe2sbSLvr8kDMu5sU4g
 YesLjGcXOJS6xmXDA2qyY9mct26QQMFH11GG4A1diV4=
Subject: [Buildroot] [PATCH v3 15/15] package/sane-backends: add optional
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Changes v1 -> v3:
- no changes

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
