Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3565606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 07:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UCobX/2m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E05226081D;
	Tue, 22 Dec 2026 07:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8KzK2Cgnbsz2; Tue, 22 Dec 2026 07:13:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 478D4607C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797923608;
	b=JtNa8RhBG0fcTQ45mUmfBdRnwtZQq00u+1TFLpk9ubfGyO/lsJ6ROlmqofCKySti2Jb9
	 eXRSwLNwBedgbTIfiti2yNIU0WX7hH3paAT5+4Huyh6U9h3bQIGA0tTjT07kfj7R2d3zI
	 4o1fRSVmlzhzad/h+KthrmEJX5L1Ciy86JG4jJ/0j/SOs5JL1MMa9rrc8mzD6adsZKp18
	 87k4U0YA+iwuOpyskM542E2MSL23K7xFu9TJAnp4+pKDZX3Ag9DV1FARBqtrlgpUBI0jc
	 SbpNPqNONgcEKew+AyngvwGM4jTAkwqgNqvoLzYcniLcdGUrSeRBDQEoDii6kv6K+fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797923608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZWez6Ft05+e6BjwdRQPrDFB96q3KmCZHQqoAalG6OSM=;
	b=EJbCck1lZ7PcARUgm8R4qgAJsfGrplI+V4wfe0AH+r3zgBdnAQ3XPrbHgcUoKQzM6jmG
	 ufwImYFZkCte+Teop3KRCPFY5/VIRQTpwpt5F7GlwuoG4nywyfSMo8EZgyO7VSE6WaXoW
	 fUBmpOM7sE3gHJdeBSkx+Nd8RfVoyyerJ5X/9PAdSD9JKv0KTKKgM9Jn1XT52yA1QPAn7
	 KEp7eaB+sNrgT08LyVKPa/Rf5h3pv4A+9qiLTb36WH4QXH+oWBltFJmCXB2WZpZLaQ3+I
	 rkvPG8ZW+4TkVDf/qKSK46eBf151b0+/lehNOu0O8eeQLS/VnQ/PzrboUGmflSfPSgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797923608;
	bh=ZWez6Ft05+e6BjwdRQPrDFB96q3KmCZHQqoAalG6OSM=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=UCobX/2miRbGt0xZkuR0/BiyBkYTS2gCeBeSNrUtsz1mum7FsLZ7F2BGhX09KhWZz
	 KTfsBOBPe0ZMi7yb/Fh/crwr5iMeXy1O5ROUg6FjMvPS1h6YzSX3K8ZuchsJ2LRJub
	 hD/OtcNBIkDVuMO+0b5hGNMiDv62i6xSvlk5FnuG3oYnfhFHL+ZrO8eNHPlA46IBRr
	 G4qrPkblzSHLZV/fiVTCmJAQnm+fBg7QLRd+rNZd7K1wc/s4l+WeB3mwl5O3qmJHcL
	 Lmq+4IXOQY0hJoFKirN4InZqvZai+7fURg11Pr3wi7276DTzUPR6tcXNTCudMYZaeP
	 f0EPXrfrM7a8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 478D4607C5;
	Tue, 22 Dec 2026 07:13:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 55A6D6C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:13:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3258C80AB2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f0EYgUyZHuDV for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 07:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AE8C80AA1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6AE8C80AA1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:13:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 53D0A1814BD; Tue, 22 Dec 2026 08:13:19 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 08:12:52 +0100
Message-ID: <20261222071252.2129821-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/1] package/{python-}protobuf: bump to version
 37.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v37.1
https://github.com/protocolbuffers/protobuf/releases/tag/v37.0

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

---

test-pkg config:
BR2_PACKAGE_COLLECTD=y
BR2_PACKAGE_COLLECTD_GRPC=y
BR2_PACKAGE_FRR=y
BR2_PACKAGE_KISMET=y
BR2_PACKAGE_MOSH=y

Pipeline:
https://gitlab.com/heinemml/buildroot/-/pipelines/3229516515

Failed armv5/mipsel32/mipsel-uclib fail due to unrelated configuration
issues of collectd.
---
 package/protobuf/protobuf.hash               | 2 +-
 package/protobuf/protobuf.mk                 | 2 +-
 package/python-protobuf/python-protobuf.hash | 4 ++--
 package/python-protobuf/python-protobuf.mk   | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/protobuf/protobuf.hash b/package/protobuf/protobuf.hash
index fa913949d1..285d15547a 100644
--- a/package/protobuf/protobuf.hash
+++ b/package/protobuf/protobuf.hash
@@ -1,3 +1,3 @@
 # Locally calculated
 sha256  6e5e117324afd944dcf67f36cf329843bc1a92229a8cd9bb573d7a83130fea7d  LICENSE
-sha256  3d9642a662d10e68ebae5e53f14dcce5105684212d5078f8e0d47d1ab3ae6b64  protobuf-36.2.tar.gz
+sha256  860ce50b453364b758cec7edd13d9adbb999e00eca5a535bc5bbe5c0d2e7cb61  protobuf-37.1.tar.gz
diff --git a/package/protobuf/protobuf.mk b/package/protobuf/protobuf.mk
index 7f42b40f04..fe59d9bead 100644
--- a/package/protobuf/protobuf.mk
+++ b/package/protobuf/protobuf.mk
@@ -7,7 +7,7 @@
 # When bumping this package, make sure to also verify if the
 # python-protobuf package still works and to update its hash,
 # as they share the same version/site variables.
-PROTOBUF_VERSION = 36.2
+PROTOBUF_VERSION = 37.1
 PROTOBUF_SITE = https://github.com/protocolbuffers/protobuf/releases/download/v$(PROTOBUF_VERSION)
 PROTOBUF_LICENSE = BSD-3-Clause
 PROTOBUF_LICENSE_FILES = LICENSE
diff --git a/package/python-protobuf/python-protobuf.hash b/package/python-protobuf/python-protobuf.hash
index c4b333e629..abc346e0b9 100644
--- a/package/python-protobuf/python-protobuf.hash
+++ b/package/python-protobuf/python-protobuf.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/protobuf/json
-md5  905e08d5b281bc0255336b03db97f57d  protobuf-7.36.2.tar.gz
-sha256  497d0463ff3316681da6c0b9e8d06cb465d61abce00b613ab42226175644d1bb  protobuf-7.36.2.tar.gz
+md5  a005d7e0c7f487338a8e7440f5568224  protobuf-7.37.1.tar.gz
+sha256  31850dc4fd9169be656bcf8f02821cf58f952e50470e5d528490e07d0cdf6019  protobuf-7.37.1.tar.gz
 # Locally computed sha256 checksums
 sha256  6e5e117324afd944dcf67f36cf329843bc1a92229a8cd9bb573d7a83130fea7d  LICENSE
diff --git a/package/python-protobuf/python-protobuf.mk b/package/python-protobuf/python-protobuf.mk
index 8903b4629c..6fe1ff0d5a 100644
--- a/package/python-protobuf/python-protobuf.mk
+++ b/package/python-protobuf/python-protobuf.mk
@@ -6,7 +6,7 @@
 
 PYTHON_PROTOBUF_VERSION = $(PROTOBUF_VERSION)
 PYTHON_PROTOBUF_SOURCE = protobuf-7.$(PYTHON_PROTOBUF_VERSION).tar.gz
-PYTHON_PROTOBUF_SITE = https://files.pythonhosted.org/packages/d9/89/5b8517baa72f84a67b8a307ba953c91057af618bf40bf676f3c03551f8f0
+PYTHON_PROTOBUF_SITE = https://files.pythonhosted.org/packages/09/7c/fce343fae4aba7b09f027d29c98eb005dc464f7ba12eb3b6b43187c3a178
 
 PYTHON_PROTOBUF_LICENSE = BSD-3-Clause
 PYTHON_PROTOBUF_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
