Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB7C606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 16:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s6s3dUgu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3C0360A80;
	Tue,  1 Dec 2026 16:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PXV0DNWX5nGe; Tue,  1 Dec 2026 16:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 554D0608DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796141723;
	b=WHbosqCCo1e4fZbgy9MjFWWHZfhh+Kcls7NZ5TyvyPu5QiVi3k0Wyn49UomMfPNjnFhl
	 jBBkE27TfzPQT53kPgpTtkLlRYOxCdpisGpPUb7meqy4QscnlPWzyh4gpNXN7GfQRLCAR
	 rBYAqxv3xWzmEyG466+1h8JGEgk2d1ms/7fzt0swsUs0wPT+Aujji5msIXSBMtCZFqfva
	 aYRsQ9CuD05IRevN9/+pAHM4lDjRahudVTpj5r4okrd9Q5xuwWUJUN/MzB0KMngbbi5v9
	 p7MtdySUWJEej1xBTOMzaiKs5y3Syic5/GBWrZvmL7s0+jjlJ/Q3Gclum8Dt6fHD9kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796141723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=/X/tWaeQ/1xfGx43rHIejXtLq0jWkXSIqYRFxzd5M/4=;
	b=o3fZHjziG4o0nodEMDixFD9YqkUbK51UtOZpq14UQPx+YyQJw1yP+i4dyoIge4IgmE9J
	 5v98vCPaXvGr7CBSl4Go06QBsISWkjLJg3/MOTqbW+EZFcTlpV4KhLnGIMCXH0WUe8Zwt
	 v2O7tb6Yf8oY7ncnevHHzPrsrrP5CqwGlhMWfzOMzhrEl1YLCHH9egWpEQ08v1rCSFiHN
	 R2AbAjK4Ktmhso+jE4SEYSFnqeTCD9fIsZUN8q5mIbnxzxykRz+T7A0fXUjlZnTP63YTn
	 4zL/LxU/XlP+JyyhdKleIOhDVnzZf3GRf/1LrKqy+e/a/WxB7nBEIc3bJfocShvzXQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796141723;
	bh=/X/tWaeQ/1xfGx43rHIejXtLq0jWkXSIqYRFxzd5M/4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=s6s3dUgupD2N0J1nK5zy8GrAu4g/tAInHqjsCDj75Dg4t4LhJAzsBxBWpBrV7O1Eh
	 0km0HG8cAH8jpiqbhP7RGTpcPw6Z91XjtmDURwjwx/VBt8QAYMQOm5egrpABaCYLnW
	 vjlpimOD7piUDyaUcU9llpcBQUOqiXDkpZcbllskrnCcRgSGCcz6QHM+1y+in+T7U+
	 kqzPm6kUMcAd5yOfi/QGUvxCj8RBk02JQtta//UFy3GsqXARz3KVdEwiDuo7jH5ixM
	 voTqT2mPN52GrwnTJn2pvRx2EG002QM53Q+2p3z4gLDlgAvAP6K0ABd2FM0nE1b7xv
	 eCzbENgZ4MK5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 554D0608DE;
	Tue,  1 Dec 2026 16:15:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DA6E49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6F58E40384
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4T4eo_a7c0cL for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 16:15:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C89AE4021D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C89AE4021D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:15:20 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796141717; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:ovtBJuORSiAnNbrbHh0TXiYPBBmj
 f23hSv0J44Mxd7iA3N0HSiycWk4ycSW3RoLYvd7qaKADo3n0PTOPMRtMyIv08MTdqDY3Rs8mHAh
 ZUXI0p7kQozRVQHPx4HEuoYnU5AtFnb7h+EBBEg9r5KoL1fqVbYDuN6pdj5U7NtYFfV/zDzYlcS
 mvClOLjogZqrnmKYGjyGj9gibVaWAkS/r7M0ggyDpqbLWRVlb00Y1PqiDVAyVAdHWrWw+FDwgRm
 iwbvBUp1v4DWQpYEV/JyQKDN9CU6JSWNVEeT7hMN1siDbMLYUDu5Vau01OLyxWR5UaPoWnDG/G8
 ifxrJlHi0Ymrew==;
Message-Instance: m=1; h=sha256: 2ZwbFkkfYRdUS8OFkDb/CEtpYCQ205g+nvdJe67Uwrk=:
 qF6sJbXuulrwpkAVWA8Z4dlja7SCZvtOF5tJqcJKJvw=, sha512:
 fl1HbBqCfN8ndBXbZx0xVGK20yvPsJjZCbrrt4CIAzT/S+BlEYrjUQuIX6DEwlzjnM/pewkZZVbHWuutVtOSfg==:
 5GyDD4GLhOrgtuVs1gssyGL4dNmUPFCyl9yHLnoke90AsLjZQSUoatCaAKdtV59s+j8tuVMa8PweMtiVfENfjg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MIMfW-1xkTjc00c0-003WKR; Tue, 01
 Dec 2026 17:15:16 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Tue,  1 Dec 2026 17:14:59 +0100
Message-ID: <20261201161501.2150863-3-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201161501.2150863-1-fiona.klute@gmx.de>
References: <20261201161501.2150863-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:2OYiY6hGRGnacdFb/7lG4UMa4jccr/xIeLNZ/MEovYGXFxwYFJe
 BSphIET6y2dTP2ML5J2yK0kcEX/pSleDx+Ez3zn6Lp/cfDfVaVhaha483gtDG/SqrT5ckKg
 +kpuPjsU6GTuuJ0Hr14++YQIKAc4U1S5dnhAKXfoi5duNgTt68263w/S5TUtehraU8T2NoD
 XlboFBjqHHdoWeiiM2MWg==
UI-OutboundReport: notjunk:1;M01:P0:bCScjJiQaeI=;j49I2oxM4Tkcyf/Ga4AcFSJdplJ
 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
 qbc5vdOXqWPs=
Subject: [Buildroot] [PATCH v3 3/4] fs/cpio: configure Busybox applets if
 using Dracut
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Dracut versions before v113 tried to call "busybox --list" to detect
the links to install, which fails with a cross-compiled Busybox
(unless Qemu user emulation or similar is set up with binfmt). Since
v113 the list can be provided in the DRACUT_MODULE_BUSYBOX_LINKS
environment variable instead [1].

[1] https://github.com/dracut-ng/dracut/commit/ead7b349c37d4943cfa16e5e119e362a2af71940

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
No change in v2 and v3.

v2: https://patchwork.buildroot.org/project/buildroot/patch/20261130171408.3637890-2-fiona.klute@gmx.de/
v1: https://patchwork.buildroot.org/project/buildroot/patch/20261126192435.1826415-6-fiona.klute@gmx.de/

 fs/cpio/cpio.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/cpio/cpio.mk b/fs/cpio/cpio.mk
index a87d4d7f9e..ce39e47d93 100644
--- a/fs/cpio/cpio.mk
+++ b/fs/cpio/cpio.mk
@@ -85,6 +85,7 @@ define ROOTFS_CPIO_CMD
 	)
 	export DRACUT_ARCH="$(ARCH)"
 	export DRACUT_INSTALL_PATH=$(BR2_SYSTEM_DEFAULT_PATH)
+	$(if $(BR2_PACKAGE_BUSYBOX),export DRACUT_MODULE_BUSYBOX_LINKS="$$(cat $(BUSYBOX_DIR)/busybox.links)")
 	$(if $(BR2_PACKAGE_NETWORK_MANAGER),export NM_VERSION="$(NETWORK_MANAGER_VERSION)")
 	$(HOST_DIR)/bin/dracut \
 		$(ROOTFS_CPIO_OPTS) \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
