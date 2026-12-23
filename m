Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB6F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=plyZYIbN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I5M0ITdV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 56B8860B5C;
	Wed, 23 Dec 2026 11:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7YaFTDapcSj; Wed, 23 Dec 2026 11:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33E4160B15
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024708;
	b=HbEMPRH5aPxiT1lt4JgzZ+Idpf8rsK34KfQoqw6RG8Zx4Okp2ikCX3C2JITIrzi5/DJ7
	 mG0dXxXAQ5En5lQSMDeCKz5Q1pKCXWT3IPWz4v4kTrENIJicwN1thwRrCBw4BmlTksYVr
	 4HOr8exIFkx5sTIxExNwUADQ3F/vViFNcgdVw5eHqTvNWiubQXjLes0OP/JvzpwBzHVLc
	 30P9gcDLkK2MONRwvNKBRIkJYHO9U59Yh3frusALxoNFUAEQcb3Tevdar4VH3AJcUBtCS
	 tRSg6xyrIWv/CBmlfv7ELvoCxFi7MtWnvtLKQi//wxzks+0GwRZNMYBJuNvSp2zkhNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ut8+bb8MKhTZtV9nkXruPWGGFKKMRauMtwcJmv+7iGk=;
	b=gnDTRslnqTMyljgcDdX/bE1uYokEYsnFEqKVLraUsWy9pOOWfRh38RDiXUwNOJnUSomE
	 5tDtZ6Ut9m4L5GFGDfYbplvDqxR1GN/9jkh80PZ2A5TT8gAv85j32h2Q3wsOU2p5vEzWA
	 b2LAS38MyW1Wu8v+gv/3lY6u7GuqrSuTuZaAvqU1rlrHnmhQ+La+BkbPqjUgbN8ERy4gW
	 NmTLzL9KVYz3RhuDQEdgYxjRPvlYDrcz8HzLi8JOTkmX7qWdV0GO0aQuT0575Ru4WAqgl
	 1Lg1Z1Qt1o3/DfOaThUmi0JZjTqBCwMD4UkeZOkQTdzZscZcwvhSv9SPval7BFboM2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024708;
	bh=Ut8+bb8MKhTZtV9nkXruPWGGFKKMRauMtwcJmv+7iGk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=plyZYIbNV5AI+RUGJI/FAaUEEA5gO0kyamI9v6DRPwu7ThgfppRc15bapDr/5Aktr
	 h4y27GoMbrRjDdfVPQl2u45GWjXnrxxSgDVfpz8B2hjNE8sGgdpgVOfFfyaaFM2bup
	 /pZbrDVND45Ff4Eioso30MClSlbFxzZqOPXXV1z+YLLzd3TQY2i49sTxGq8SpAv5Ij
	 9r3/Yvyh0GYvjlAFsY/JbIDT3iAOy9+R63V3IOFQcaL+yHcpKwun1XDsITQ+mFy5mp
	 mcFBmxZmJH9iILFPi04OmzppI3AAODYJ2tym4QjENvzmjZtu4DpWT8ACkN16mPH2ji
	 qIC8bk8lpxKmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33E4160B15;
	Wed, 23 Dec 2026 11:18:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E298A2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C8D92401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5-Evdy4OjeOH for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A019B40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=I5M0ITdV
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A019B40120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKMMxTfGiV5J9gKMQxEh3l; Wed, 23 Dec 2026 12:18:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024702; bh=xWxyeF8sIMHttVIFaLknUkYJglONmLyb2LZUHidF9KQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=I5M0ITdVoKUpGzSn9v9y9kjaNmivPBbksRUwCB7lRBGU0SFAoTar6xpY4sP5qwtiY
 9dLuSRO4dEIUzg6nljgzj078THXF9OjIZSeeWRJwZEsPZX/ifZTGSrNsgoBNA4NVnw
 6ACp4HEXWF+Bg864XGC/4Pk/lE7pwCwb6udN30D7Vx4NeKoZVUtSzOwP3rSzLuyfsf
 IGgVAdm156v1OJYa3u9O0Lam0RHiMY0hcCp1sboTjUYxr7l03vf/BeFIMTYYCiEXUU
 +d+tvtxgTXMcUDiHWQVVtXkwguVsrjrpDxI+Ej7yHnZlhU1Mt0ZgYAVBIa19hcLatZ
 k38Z6LGLgY6JQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:18:12 +0100
Message-ID: <2c13712f14fb81b816527e2f8a994f2aec877aca.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGqbz7uyWmk6JtNN4/+NOcwe5edzTPDUsL1E8ieCmeX1KbeGU6Zylfvt6M89NQ/tzaqHXC3QkzRKsUPXMNyDgb90cDR4x0GOeSCcRvldpFelpDU0FMnI
 WuQ7FppzLzSnrXGW1fnpphQbZTqNlAKtTabI448VHeqvlXH+gaTki0b/7Mpd9wBfEw+naQ4PCCwsz3vN0urombRLaCXdOEFvlMc6r8jbYEdpwzi9dNau6XTP
 wP9z32eMJsj+vM/ggNBQGFfgo1phy1PN2vamnocaMeQ=
Subject: [Buildroot] [PATCH v2 9/9] package/sane-backends: add optional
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

Fixes: d4ffda0649b0 ("libgphoto2: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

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
