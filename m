Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780AA606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 09:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KeFwlhAi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52F17407B9;
	Tue,  1 Dec 2026 09:02:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJHMjs1FH56w; Tue,  1 Dec 2026 09:02:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43305407AD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115729;
	b=UrBrK2GFo3VGglsKJjcMR17A4+cQhusAezQfHQiGo/RZIErdSQA/2E1c7mDgPHsWd6n8
	 ecHxNsOYWOP7httfyKtvEQ4n+uVLjGWsKu9oEHEdl2u4fC3CMEzf5nRGOwgRkp/Xm2YC3
	 6Kxd7uh45rTGV/CZm2QpVDKpoieL3ikxipgunUCrh6MopgUoSh1O6YuFYqTqxTtvRRzbN
	 ZeVt2L2vL70OLUMGTBjQRWMvDz9lQiiTWG4HksQVnG0GvM/vNuyHvI3Oh8oW9d9SHOk/T
	 820K5W+zw9V5ukxKKxNHDoIKQLs2vjnSdvBKZOos5bWgGClRenm4Jm+dRxOUnmdKRFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-Amp-Result:X-Amp-File-Uploaded:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:To:Cc:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WfeeqV41OcrDaoTXFdk0O4MbiGEMPiwAnPqgKW1xwR0=;
	b=e5peh2S5wAX0MSWThnfUC+NXe+MgJ2/W2WIN1tNGIiFOo4ahuRY0lnG8zplIKDbZ46uy
	 N1bSEnzTHDnOLVVbQuJP4uvmbCKzuWiBUvY8j1qOYe2q5jnQmWwQiIZcAVmGBS6XP1Kdx
	 DR4Ds4xN1MaFm4B/Y2hvZcdiapGAGTuuWhf8kbog7H1DPr4zkrDjlE2+jglUkwDdlumfr
	 ja9YzOeUNoVRvJjPzn1LEFJgG1hR8kyzv2SjgpHL7YJhh1VNBy1LBR501uKCEGaQKtJf6
	 fFVNZEoLR3ZGWSUkfhsUn4LYP3JzHHkru8qmO0A1iWSlFaSLc0/WdyM3CjYowmNrxbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796115729;
	bh=WfeeqV41OcrDaoTXFdk0O4MbiGEMPiwAnPqgKW1xwR0=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KeFwlhAiDLft9qHgPNdL109ZkKDHkh/1rw00WS4iRvXQ66+VAdL5Tsocka4IQv+DD
	 Wtb0iwGR+gU5YINS4VADaP9DsYRdvVspDd7dx/4cWjQ2AsJBGhnRNELFe27LYX5eng
	 S3TCbPLTRsjrrcEd9dHSvJ65EURwo40fcVUbU/2pIYs2VHx4sVNZpz38JkeGakIhUZ
	 SQtg426Ov41DQitPNZh+O9IcK/Y11zlL5QSDYg5VmmQfYNYym3Bin9mOYCe/Hg/Pi9
	 PyE1BJBYMMYD8bJfIg2U+ySSTTtC0C6Mug2z2BZ+FzWu72nph8n9Y4rZ4AihROMxZz
	 ew1kB2jH8cOOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43305407AD;
	Tue,  1 Dec 2026 09:02:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 287633C0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 262F681027
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXxgGlksAZ4X for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 09:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD1CE80FAB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=23.90.104.144;
 helo=esa1.hc555-34.eu.iphmx.com; envelope-from=lukasz.tekieli@mobileye.com;
 receiver=<UNKNOWN> 
Received: from esa1.hc555-34.eu.iphmx.com (esa1.hc555-34.eu.iphmx.com
 [23.90.104.144])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DD1CE80FAB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:02:04 +0000 (UTC)
X-CSE-ConnectionGUID: ylmC80xrSnGzUh8WtJE3hQ==
X-CSE-MsgGUID: vqWOZu2cSEaQTYVz880aVA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces03_data.me-corp.lan) ([146.255.191.134])
 by esa1.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:00:58 +0200
X-CSE-ConnectionGUID: SP8k2rWHSVuO93oT7fQVtg==
X-CSE-MsgGUID: 1p5EDrQQTbaL3lQOlRjX4g==
Received: from unknown (HELO epgd056.me-corp.lan) ([10.154.54.3])
 by ces03_data.me-corp.lan with SMTP; 01 Dec 2026 11:09:18 +0200
Received: by epgd056.me-corp.lan (sSMTP sendmail emulation);
 Tue, 01 Dec 2026 11:00:56 +0200
To: buildroot@buildroot.org
Cc: Lukasz Tekieli <lukasz.tekieli@mobileye.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue,  1 Dec 2026 11:00:50 +0200
Message-ID: <20261201090053.2284997-2-lukasz.tekieli@mobileye.com>
In-Reply-To: <20261201090053.2284997-1-lukasz.tekieli@mobileye.com>
References: <20261201090053.2284997-1-lukasz.tekieli@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] toolchain: do not preserve ownership when
 importing external sysroots
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Lukasz Tekieli via buildroot <buildroot@buildroot.org>
Reply-To: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An external toolchain sysroot can contain users and groups from the
distributor's build host. They are not needed in the staging sysroot.

Commit 2c23e937660f replaced cp -a with rsync -au to exclude locale
data, retaining archive-mode ownership preservation. Buildroot already
adjusts permissions when copying the sysroot.

Preserving ownership makes the copy depend on the receiver's privileges
and UID/GID mappings. In an unprivileged user namespace, rsync can fail
with "chgrp: Invalid argument" when it tries to preserve an unmapped
group.

Pass --no-owner and --no-group to both rsync calls. The destination
filesystem then determines ownership instead of rsync copying it from
the toolchain. Leave the other copy options and permission policy
unchanged.

Signed-off-by: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
---
 toolchain/helpers.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/toolchain/helpers.mk b/toolchain/helpers.mk
index 62d80fab8d..0845c69c8d 100644
--- a/toolchain/helpers.mk
+++ b/toolchain/helpers.mk
@@ -118,11 +118,11 @@ copy_toolchain_sysroot = \
 			continue ; \
 		fi ; \
 		if [ "$$i" = "usr" ]; then \
-			rsync -au --chmod=u=rwX,go=rX --exclude 'locale/' \
+			rsync -au --no-owner --no-group --chmod=u=rwX,go=rX --exclude 'locale/' \
 				--include '/libexec*/' --exclude '/lib*/' --exclude '/sbin' \
 				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ || exit $$? ; \
 		else \
-			rsync -au --chmod=u=rwX,go=rX --exclude 'locale/' \
+			rsync -au --no-owner --no-group --chmod=u=rwX,go=rX --exclude 'locale/' \
 				$${ARCH_SYSROOT_DIR}/$$i/ $(STAGING_DIR)/$$i/ || exit $$? ; \
 		fi ; \
 	done ; \
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
