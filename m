Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEE7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B+kHqbiW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZRC410BM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C22A140CD4;
	Thu, 24 Dec 2026 06:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fWPTG7BNH-8r; Thu, 24 Dec 2026 06:56:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B864C40CC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095395;
	b=NaUE2hyoweiFC3pxsOBQOxS7E+si5jSOVneGHLXW6lQJ54AiVC14+PYEos9StGu97yKp
	 Ue0FU4Q971I8HjQrXKqgemZO3gQ+xTCvt8KKS9RSjmTct6TpXAD2NoygQKMLPhgvaGgzE
	 dMDg5M9YH6Ps9vjiUpWvXNgnS+3ULI4gYfBdAvcn5tw6xHX6EQRNWpAUDlxJEie9ex+po
	 /gvDvuRNEehfRB1u4z7j2U9clmZV2qU5ijahmy4fN0mvjuMASzQQuVqrYd1A+cT/VB57E
	 WjMZPXjW6qpPcEjgKLxyk4ALYXqF30r4SlHdSBCHCxUWVkJpToi+JDsRMd5HpI7ze6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8bX4u1hoj8qNcNoJQkSymrZF2FFsfyyv6I0OnsGe2iM=;
	b=oMI4vE1fRPOgaYWLaLFLA15++qO6Md9ksM/iGRwgYEoJ40R8fW1PdqpXo0XuBZnnwlNl
	 H9QQABaC+w6e1RXsXAWFUjOhykPoCcRa/uHuiFWIbAZ2TqTRM3p8jaSTtrfcGpqIHxuNo
	 shANSWQSiDLvAXBezgCd3BF0XRRvmtXIhonqWjFZID20kqroATqnNSH1lZUPW3TpQASof
	 iuzzDh9VOuyoVlaEoO7kPyFq4iigjH1teMTtfiAO7Dop5YWO6NkfGSBhsteoAfFyjPzk5
	 7Lqn8O55f6BwIH8Bfpy82KwZwLOcQzoVwSSz4yfwQkXw/kCBah7ssDYjassSYQG2idg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095395;
	bh=8bX4u1hoj8qNcNoJQkSymrZF2FFsfyyv6I0OnsGe2iM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B+kHqbiWdPdiMyLeqhgtPOEig3mX7k88YSUgRp/S0VXpIZjp30nQ2RmmadRzwCTie
	 mMh9vRT8OxyZo6Y8qHtCQRcjxOVsQH14hZYaOU8nCICuDitylmn7DTPMO8WyaaZ2qa
	 TN6l4ko14P9br4XxLHdteNqa/c6aGlDSOUyWkgh1RN+bd9sqa0SFMyzkV6UvK09KXi
	 r+9GhRcW0Sx/oAyoqHeUI1CnXNB/cp5ax7IEROE0yITYxpACyCMiozvp0EsCJeXFCs
	 EDSYY5stPGD9IIpm+D32dJUNwdkbpllXXFJoN96ZbHR5+khvSVm2ZcmxPBH9PjCCDP
	 vIrVFbO3vQuvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B864C40CC9;
	Thu, 24 Dec 2026 06:56:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BD502A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1C1880FF2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jn2S71yuC97h for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AD54980996
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ZRC410BM
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD54980996
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckVxINK7iOfWgckVx6LP8; Thu, 24 Dec 2026 07:56:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095387; bh=GERQo46kbx0qYde1pqqvFE0QSOa14VLOn/DeZi7Z/j0=;
 h=From:To:Subject:Date:MIME-Version;
 b=ZRC410BMeAWMPEIGVAdbk+C6Bh2OBaW3ZRKYGC3aB2GdmMMHhGNvOKO6057MbW1xr
 EK0f9kBivbyySl0KIEhh1uUlSaJeU48TqP2VQkfL+c2qmEbiNZdj9c/ZpQrLoXwCel
 6OaqVLqiEputHh0E6RBsij1Wrt3sjfAknr5gusI/3RTDvyETzEgW0TrnYeyrDOTqwm
 s2FZXEsM8u/sAzRZ1VpCZdjhjxyaUrtOWPw4M07IKxfC+W8njL4byNXEAT3JFkH+2S
 MGbI7xWpzAT54c2f5a8jY1WvGNTO/67J/asV8dUQrcW3d7WNTWEw3RmUClEl9CPgq1
 auBarCW3BY+VQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 07:56:20 +0100
Message-ID: <0c62a2d5959299a0428f9042f3d497f812324d93.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMUO5Y6JMDjR/IU6C8dfm+D0EtZ7FsZGyxVLnQH4tmuph2a4svj3Gz+cM3mH+6LVt+RXPu5IyZltNWoU96G+Vt5cn4lsrweXKqM3fPLkHFx+DiHBfVFT
 Vq5Po12dnDlZgOJAdJFvPmbhh/9nlYKn6LMZUaeDt8ucFLJoOjngMITrj8NbjsjP+cIwP2m4hkpIuDJddD/a0MpVxxLTGaHJjbMSoAW5akWiv3DW0/up4YI9
 R698mdkNt1K2n8WHVnIJCRfjmEYKPostP0RdQZP6avM=
Subject: [Buildroot] [PATCH 01/21] package/mesa3d-headers: add optional
 GLES3 headers and gbm.h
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

Binary GLES providers using mesa3d-headers may support OpenGL ES 3.x,
so add a hidden option that they can select to also get the GLES3
headers. It is not enabled by default, as programs like kmscube build
their OpenGL ES 3.x code when GLES3/gl3.h is found, which fails to link
against an OpenGL ES 2.0 only library.

Also install gbm.h when a GBM provider is enabled, so that binary GBM
providers don't need to ship their own copy of it. No provider that
installs its own gbm.h currently selects mesa3d-headers.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/mesa3d-headers/Config.in         |  4 ++++
 package/mesa3d-headers/mesa3d-headers.mk | 11 +++++++++++
 2 files changed, 15 insertions(+)

diff --git a/package/mesa3d-headers/Config.in b/package/mesa3d-headers/Config.in
index c4efab673f..08837c30c6 100644
--- a/package/mesa3d-headers/Config.in
+++ b/package/mesa3d-headers/Config.in
@@ -7,3 +7,7 @@ config BR2_PACKAGE_MESA3D_HEADERS
 	  This package only installs headers needed by other packages.
 
 	  http://mesa3d.org
+
+# Selected by the OpenGL ES providers that support OpenGL ES 3.x
+config BR2_PACKAGE_MESA3D_HEADERS_GLES3
+	bool
diff --git a/package/mesa3d-headers/mesa3d-headers.mk b/package/mesa3d-headers/mesa3d-headers.mk
index b703b0b8df..d1e163a4f1 100644
--- a/package/mesa3d-headers/mesa3d-headers.mk
+++ b/package/mesa3d-headers/mesa3d-headers.mk
@@ -58,12 +58,22 @@ endif
 
 ifeq ($(BR2_PACKAGE_HAS_LIBGLES),y)
 MESA3D_HEADERS_DIRS += GLES GLES2
+ifeq ($(BR2_PACKAGE_MESA3D_HEADERS_GLES3),y)
+MESA3D_HEADERS_DIRS += GLES3
+endif
 endif
 
 ifeq ($(BR2_PACKAGE_HAS_LIBOPENCL),y)
 MESA3D_HEADERS_DIRS += CL
 endif
 
+ifeq ($(BR2_PACKAGE_HAS_LIBGBM),y)
+define MESA3D_HEADERS_INSTALL_GBM_H
+	$(INSTALL) -D -m 0644 $(@D)/src/gbm/main/gbm.h \
+		$(STAGING_DIR)/usr/include/gbm.h
+endef
+endif
+
 define MESA3D_HEADERS_BUILD_CMDS
 	$(MESA3D_HEADERS_BUILD_DRI_PC)
 endef
@@ -72,6 +82,7 @@ define MESA3D_HEADERS_INSTALL_STAGING_CMDS
 	$(foreach d,$(MESA3D_HEADERS_DIRS),\
 		cp -dpfr $(@D)/include/$(d) $(STAGING_DIR)/usr/include/ || exit 1$(sep))
 	$(MESA3D_HEADERS_INSTALL_DRI_PC)
+	$(MESA3D_HEADERS_INSTALL_GBM_H)
 endef
 
 $(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
