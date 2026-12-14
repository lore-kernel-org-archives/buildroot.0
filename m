Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51D6606A329
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mW0H1sHN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=fJ3P72BW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B122D608B1;
	Mon, 14 Dec 2026 16:50:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dttFPk1E9UgG; Mon, 14 Dec 2026 16:50:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D4A5608A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797267048;
	b=smaJU15M1kbcKntysW29FR0iQgWefdRCONoyQ888nOrWxHuJ3FW5Kt591Z1RbHDUa1bD
	 rI4HrKxvFz3H1IXfc6ZviV1FMkbFIRsUTWHB21N3nGnrg4mw3NijcC+mXw1v4/rveIgKL
	 u6qFJZMQQFf5Jcz647RI8BrH0CSzIy5bZl0Xgl56GxkxdOEla2gAwuAxPR4MGw7JQojsR
	 EL+z7MI9lXePi/eAzmCs+H/pTCS7dp5j7+NpZmp3r6Rf1oxvK3n7PfmTx1T5jiTxj2hzX
	 W42tZXTTsFB8LX4ryUV5bQLtm28+hACOL4KATEMsxz1XgXsH2sK92QtFKOkWfkRxCfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8qSW8VkFQ7EO4tkg9uYEJiZh3VvlmNSDsJ+XMcuTZaM=;
	b=hQAlkUMJq/l+qOLShc9MkoZXePgzS1AZC1MTYCmb/x9MKMTW9aDKvjQqcl8Ln3FNX+ch
	 RmV+jibDm+t9U1h7/80ciwgvcsLgj9BPIy7AfQ8S39BiGtI1RTRKNSW0muBf9S7mugili
	 wgk+osIwmhHHzugjB+t8+X9zSp3rZ7xCP0SDdi6v4EeKXEH7Q9b6FWXsfFpSgu+g0n5R0
	 A0YLh1WENCREjLSHy9SNKwQByuQuEDtMUF9//wtSRoQZDEzFeVPc4nP4fU3Ykc/4l+1Bn
	 Tf99RuzOW7VYOFJcIXSuQum+H0JmnvhiBLo8GNu05C29u9ICAbE7Sal8EH0Zb9DEFPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797267048;
	bh=8qSW8VkFQ7EO4tkg9uYEJiZh3VvlmNSDsJ+XMcuTZaM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=mW0H1sHNawhj0xhM9Mg1TuvqYqE7NemQ//JWVEiOU7wL1KAht+MK4UPlgSsBZnxXn
	 EEXoNnUYSWK9rn68C6zcOqhMGTADHs4B4kF5wJFt1ZWVfrjlmbbFzpBdNgDxn54fjT
	 mTGm65tLmCTzJuMR3Feu6zQgT8MZNOxjMHW0O3Dr5DVrPV6zTW4ktvO2cGNN71eqm6
	 kbfoeX+FDPOoo67RqUK4bXxcevdsZEkf8E2zk/SkKRCEmsbS7o3pgKYyb0SD1eEMIi
	 f90S4DlxNf0at2iL9TR0R1KBSdQN8vXbfRegxRNVOUClTHvCUMpAZqnkfMQv8CgETo
	 X8h8OnAA0j2fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D4A5608A3;
	Mon, 14 Dec 2026 16:50:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 123BED3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:50:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 03B35405AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FokiMPdpoyPv for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 16:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65959406B2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=fJ3P72BW
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 65959406B2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:50:44 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=fJ3P72BWqe7atX82BtgJvKenOznqVH3KXZSxmVMnsgVjbvCTHnb5OGgs1IEuswNhR/TFiRmQ9T/ip8kpPXE3qaW6RpHfsZa+XGOS5BmF9I3SY6TrueiBtBNduTvXwuIkFyPwUt+W0Kll7MO1bOj6YScWFhMRhbpcqFBHzGagKM5wetfq2vAFo6v5m1xns9CCBxMWL72RAfvo9SuLcctLJ7ATk38rXps+q5dExZ4soJYmH/pWlT+dazKdRG5fjZPzj+xGaG3QwhpnkkGtDEqsyhwniApv7xfObSqliqbnmfSvbB2lGF5HGkmtaonwJgo/EqtpUETC+PBVFxF0U4VbIQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=esajha4qAYjItRbgmVq6ZJe9vQKqbyL1kofkhDIGMco=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 486666016; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 16:50:40 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xd9G3-00000003RDx-0kZx;
 Mon, 14 Dec 2026 17:50:39 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 17:50:36 +0100
Message-ID: <20261214165037.819616-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/{glibc,
 localedef}: security bump to version 2.44-101-g30ff431b19
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security vulnerabilities:

CVE-2026-124024: IBM1390/IBM1399 encoders may read past input
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0031

CVE-2026-121757: CP949 decoder may read past input
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0029

CVE-2026-146838: Potential buffer overflow in wcrtomb and wcsrtombs with the
CP1255 charset
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0036

CVE-2026-136270: Privilege escalation in AT_SECURE programs using
OUTPUT_CHARSET environment variable
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0033

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/glibc/glibc.hash       |  2 +-
 package/glibc/glibc.mk         | 14 +++++++++++++-
 package/localedef/localedef.mk |  2 +-
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
index dec3d5b4b5..4e58881fad 100644
--- a/package/glibc/glibc.hash
+++ b/package/glibc/glibc.hash
@@ -1,5 +1,5 @@
 # Locally calculated (fetched from git)
-sha256  5721806a1c59122cf9746a907381ebc73d32b82bf8b22a07d8345c61dd8e795f  glibc-2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791-git4.tar.gz
+sha256  e9439d22243cecd710ebca1424ab271b415fda942b7b15d2c98a32a2215e9a06  glibc-2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053-git4.tar.gz
 
 # Hashes for license files
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYINGv2
diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
index 7cc6e851be..62a15945c2 100644
--- a/package/glibc/glibc.mk
+++ b/package/glibc/glibc.mk
@@ -7,7 +7,7 @@
 # Generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
 # When updating the version, please also update localedef
-GLIBC_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
+GLIBC_VERSION = 2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053
 GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
 GLIBC_SITE_METHOD = git
 
@@ -67,6 +67,18 @@ GLIBC_IGNORE_CVES += CVE-2026-121758
 # Fixed by 2.44-87-g809fd7179d4391debd553459e58c414ef59a32c8
 GLIBC_IGNORE_CVES += CVE-2026-126765
 
+# Fixed by 2.44-93-g18d998ebe1af122188e5b08f6904f38a0d2ec217
+GLIBC_IGNORE_CVES += CVE-2026-124024
+
+# Fixed by 2.44-95-ga19add984c222ca8da3a788990126a05e358b97f
+GLIBC_IGNORE_CVES += CVE-2026-121757
+
+# Fixed by 2.44-97-g72f64a83d56c1cf5108b6d991d5750e00570944b
+GLIBC_IGNORE_CVES += CVE-2026-146838
+
+# Fixed by 2.44-98-gdbfe61f146a2360cae7c1a02f1b2df7cdb053269
+GLIBC_IGNORE_CVES += CVE-2026-136270
+
 # This CVE is considered as not being security issues by
 # upstream glibc:
 #  https://security-tracker.debian.org/tracker/CVE-2010-4756
diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
index e0f1f0acb5..48eecbb30f 100644
--- a/package/localedef/localedef.mk
+++ b/package/localedef/localedef.mk
@@ -7,7 +7,7 @@
 # Use the same VERSION, SITE, and LICENSE as target glibc
 # As in glibc.mk, generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
-LOCALEDEF_VERSION = 2.44-92-gc7f65355ebd788c705ef6dddd6030bab679f7791
+LOCALEDEF_VERSION = 2.44-101-g30ff431b19ff87d122dcfab5b6f44fca7361f053
 LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
 LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
 LOCALEDEF_SITE_METHOD = git
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
