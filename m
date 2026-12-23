Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F08606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d1GIditn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NM/RTH+o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A50B140B5B;
	Wed, 23 Dec 2026 11:17:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hw22QBh6_lqq; Wed, 23 Dec 2026 11:17:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB07340A7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024647;
	b=ce0+NiyZfwzJuoMnxVoRSs5jADxH1oDfC94R94Es+0upF6SCTKJ8bv8UsmSFY5zV8Wj4
	 7/7Q6IIixC49iXf2VGVouneYo23PYP20U95lqmubiRiZ5+m3JmBpUK2Lmp6x05UwFBZFy
	 xIWMCT18OOvkQWYncpZcZjFXDFo+DWFbHZKgOxKr3Zhfwg6S8U8Bjxo8c2ZZQeAgupNhm
	 QMpt+jFEbq7FQYhabO2KI08n9gY6XegbyZx+eTnSrFG/Iyv14oS/bY1seS6s6GBFevsyf
	 bdPX42wI40+cN0o4wrAhIptrOiFgifJeUbNMrmGb/O16EAHBL9hi8roZN8URa2RA27Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=InIdRQkbBjs0lmrWGaU2rKqNSDVcYK/LNQSijpCY5N4=;
	b=YAa61jUk/5XktoeDvNDR49bCh5FambTHmWlKMbJAlS9eWoB6tWc/RvWKNigS3gdReWbJ
	 ZdbtkIVJ3Vimfac2p4eQLnb4U3geOnhVpEgxL3+FAh2m6q8UL2g18JLXN+QPS8s2nk0jE
	 9aL0S5Kt6LDOWXbNPZrG2mWni/X2GKiclpTSuq9FJnJQa0HL37cnqB9UzC1CypjiN8dsC
	 fRSAawpWI4MGRBAMQPvaMiYfjAYefCq9BuZ+LzhGCoBaqMmtYWM7JVZRa+WhanQpULgHq
	 lmny9TiMoWng6Z/uPpO8LtiAeDNNU8dPtsa8B8UFLV6+5Hwjyt3oJzRQzJ49kz3xDTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024647;
	bh=InIdRQkbBjs0lmrWGaU2rKqNSDVcYK/LNQSijpCY5N4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d1GIditnGp0TzFRfHiIM0IQ7xFbx3E6nK0y0ufju4wmKQbfoKEA8Jk8o+vBUXp4nP
	 mV6SI5U5Ripfm8hvWzPqHkba2ok/qV2TAFHYn8If3Ur6zpV8MLrcpj2EGymI9TatBM
	 zQ40ouzEwLSzcga+uAJAV2KZYsLTCWkA2C/d4913f0qz8cUqcNTb8Dnds0fbt6aFH8
	 R35UTtfcWBs3vO9Aefl9tgcgwamCfpMV5ET3SOGcyv+dPp+aHTQA78ZP5dee7yTH8t
	 WcHN9ECGGesOGS5o9eybpA2gObRuncBHmVB6Lx2b33qJIPreU49lg44wBdkXB3/je9
	 SGdhSVL1tlKnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB07340A7A;
	Wed, 23 Dec 2026 11:17:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CF2D875
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B169360AE7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wRGYyfzrJyf1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 882DD6063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NM/RTH+o
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 882DD6063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLJx6LLE6VShgKLPxiPr6; Wed, 23 Dec 2026 12:17:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024639; bh=XVChNLZOgcsRG66ZSvJJLwygQ8vCHxHxRK28Jq+tcGM=;
 h=From:To:Subject:Date:MIME-Version;
 b=NM/RTH+oeOD1cwKbbDxljv35znCi2bRn1jMZs0kcsmuelGqDdeBDoyg/0OGl/NciP
 iIwhFy2/8NlcURA9+1RC3CqI+kk4JX1KMicHeObs7xoF1pPThhsMTRvv34wt12l9BG
 WKyKUeUylYxdBtsdoczT4u4hpNpGJhL4B1A7PsQ8mIC2uUQtj7zNnYdcYGazd9seDH
 /y5JuSBMlb8uD2SPdjEIB71oIYTMkKcOPPCzgGXcanGgLJF7JwQHeXjH+m1leWbJ3z
 e+uEp2iC79gFUfO7jfjjU7JZFnlQH8fv96Zt+27Bbf2GJ7uftIJ+eIwFOQ0OnvG4Pl
 3M0HlMhfB3alw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 23 Dec 2026 12:17:06 +0100
Message-ID: <79b051bb5d8cf3114367776a67cd359054a0c65c.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLoX7OQlDyq4Y4L0HpUVI//M6c0nnX3DKy/dZUux75bF02iXjdCiw0XYSZbAbYqkAS6JhZX4/OhkDIFHkUnFQk+gfRytzEYHtqv3ZOhPMOJM7AedIwpK
 bV+vIyOSqJQBSalrYljAiXKIpKDVgEiF3AV/OGWMwqibKeYRQP9JhEATC+Upygl9NsRwc7YdLYRpMrqKN+jM+HPyYu6zheE9/mR7+ZIDmh74uv6CL56cFlCp
 wIOV7MX9kvnPSlncpXTCHw+MPoviblF5OOtl5Dr4xlQ=
Subject: [Buildroot] [PATCH 5/9] package/libkcapi: fix build with older host
 compilers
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

The bundled AX_PROG_CC_FOR_BUILD macro reuses the C standard option
cached by Autoconf for the target compiler. This can pass -std=gnu23 to
a host GCC that only supports -std=gnu2x.

Pass HOSTCC directly to make for the docproc host utility.

Fixes:
https://autobuild.buildroot.org/results/623dd25e889971e6c3fedf36866ff1bc2fda7914

Fixes: a6e8c07a330a ("package/autoconf: bump version to 2.73")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libkcapi/libkcapi.mk | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/package/libkcapi/libkcapi.mk b/package/libkcapi/libkcapi.mk
index a113eb7b01..85ef2d236c 100644
--- a/package/libkcapi/libkcapi.mk
+++ b/package/libkcapi/libkcapi.mk
@@ -16,7 +16,11 @@ LIBKCAPI_CONF_ENV = \
 	ac_cv_path_DB2PS="" \
 	ac_cv_path_XMLTO=""
 LIBKCAPI_CONF_OPTS = --disable-werror
-LIBKCAPI_MAKE_OPTS = CPPFLAGS="$(TARGET_CPPFLAGS)"
+# AX_PROG_CC_FOR_BUILD reuses the target compiler's cached C standard
+# option, which the host compiler may not support (e.g. -std=gnu23).
+LIBKCAPI_MAKE_OPTS = \
+	CC_FOR_BUILD="$(HOSTCC)" \
+	CPPFLAGS="$(TARGET_CPPFLAGS)"
 
 ifeq ($(BR2_PACKAGE_LIBKCAPI_ASYM),y)
 LIBKCAPI_CONF_OPTS += --enable-lib-asym
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
