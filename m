Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD64606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 17:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=grTsdVaL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=FlyyRxkG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 045E36086F;
	Mon, 14 Dec 2026 17:35:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CdOmOEAPDpZF; Mon, 14 Dec 2026 17:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0824860732
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797269752;
	b=VY89CgoADg+d5986EG9pmNmWZexxBZoSIwAGPXDCGFEcMXpTJVnIwrDRjHSFpXIM9g9A
	 DewETvhYumPnsjUKWS4dHsSR3+/lOdq7EZyabbDUErn1i1sRpSz1TWYJbqj2nOYy1Jc60
	 CzGWnoMJU51rmgbbYEHD3ehryjaVWkiCeT1UZt2RxGqxsMgS704NVkSRCaniOvQ7sP4zj
	 ou5uBZp244Nvx6DIO5wQUqiw0xFmaE96tbID0xXF9wtOWuZ3iAy9IAdgTx2CjQ3P7juPM
	 OQ10r/p2Ezj11ogQcRA8e2Nk2c99WFDBkNSFaurZlEqxKvPrfHHVKP4pR6mLYzIumKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=52O2Qb/GR2LrULxBU5zr8rRkUMHeMfiQ1FnziTF4zA4=;
	b=Govyk7FKj7gZF4V2l0Vln4ZW+riWh+MmiXIJNs7pT6E7ExAJENyhMuFKnSZfJsXOJGOd
	 6AE3wPEEziRJ6gUIQDUO0edxNoj9EY3sqd2/6Q+64FFM/uvyq3aQPV3Genhc0l4ZRNrS0
	 MRF7yYRY3jbrRfg6Ftl91GkSWbeI2C5ZPVDupIO4s/8x4WW2pTeTyYGRaoBInaROrr3f7
	 cmHyydCEJHYmT4hftyFC6TZpQYQZ+3Hwrx/CeDub74zmizB984rjthiYquReCrVftORRC
	 CheKefqFdNGBqdPJrhJGgVhQ8PMGA0hwpzBxYbvswZIGStMMQA1eKqQED6Ang8b4cYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=FlyyRxkG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797269752;
	bh=52O2Qb/GR2LrULxBU5zr8rRkUMHeMfiQ1FnziTF4zA4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=grTsdVaLFn9jzZJl3r75yL0atvK1hR4KJiIIaW1Clba/+y5v4s2VQ+NCc3end74WJ
	 e/LauJ2BjGLN7fVRAnX3RYtX10mFbQKyrGHuScwcBhlqvJy/XxI0oLsSQTqiAmiB65
	 hFBWd8ukpjj2+qmHjaJwIK2W6S4Q+YQM/UEscmDU5GcNz7ayUcf41oKU6T53Uswo/X
	 BOngyXmabSbTIoH7+/8DZm3kFgfhRzHdgouZ2b6xQXuhMj19v87RV6MbR8ysHQryvC
	 ErMZScfE5C4HHHS9B7QQOYT4jSwFhfR2a9ub0XNAv+NmGGQfrJW9PFXfufvPMUJUY8
	 ifLwQcjrya3Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0824860732;
	Mon, 14 Dec 2026 17:35:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA616D3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:35:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D126D606D9
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:35:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wecFmk6IdkJj for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 17:35:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5091E60732
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=FlyyRxkG
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5091E60732
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:35:48 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=FlyyRxkG4+7thMaHB5FxVp9Thvdu3GBn2zfHUGuqR7O3IoE9Ns03jTNqXubjpz05+HW65EQHb+Is1ZW0uRDw7RkogDGguM3p+bhDUrWhdojC9OTpksLrVr0fCqFfyboRlX97OXO6KfU1SRhzhsPZdntjXmoh5bwyrd3/nodxekl8nqg14TITc5syhmvk0eNXYSX5xf72TdviE/4tXNWtZQBR6+ZR3ZwEhJZYFp/wrL52osn4eQ6AoEz6BDKhDvwdMPog5OLbQomiSgnGM4+gdBLrAGwurc6Ik6GGymixpl/tmV6EZBsytBKAcG9P3d1qXO5MWlF7zmvnoVkI8aiA4Q==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=cHZNHcNE3mB556hdQ64KiJaUtCEiUmd7uHFs+1Q2HDg=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1356501883; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 17:35:44 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xd9xf-00000003moN-1vqX;
 Mon, 14 Dec 2026 18:35:43 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 18:35:41 +0100
Message-ID: <20261214173542.902600-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/git: security bump to version 2.54.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bagas Sanjaya <bagasdotme@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:

CVE-2026-111760: Recursive clones are susceptible to Remote Code Execution
https://github.com/git/git/security/advisories/GHSA-vp2w-7xxj-jvxr

CVE-2026-113408: Path traversal in Git allows writing to arbitrary file via
cloning and committing to bad repository
https://gitlab.com/gitlab-org/git/-/work_items/809

CVE-2026-114467: Out-of-bounds write possible in Git when git-merge(1) used
on tag with more than two GPG signatures
https://gitlab.com/gitlab-org/git/-/work_items/810

CVE-2026-114469: Out-of-bounds read can crash git-apply(1) when binary patch
inflates to very large size
https://gitlab.com/gitlab-org/git/-/work_items/811

CVE-2026-105437: Heap corruption during large merges
https://gitlab.com/gitlab-org/git/-/work_items/814

CVE-2026-114466: Arbitrary data can be read or written through
git-fast-import(1) and git-fast-export(1) features not marked unsafe
https://gitlab.com/gitlab-org/git/-/work_items/812

For details, see the Github writeup:
https://blog.github.com/open-source/git/git-security-vulnerabilities-announced-7/

Release notes:
https://lore.kernel.org/git/xmqqh5hosgw5.fsf@gitster.g/

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/git/git.hash | 2 +-
 package/git/git.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/git/git.hash b/package/git/git.hash
index 0b927e5989..5bb03a8aad 100644
--- a/package/git/git.hash
+++ b/package/git/git.hash
@@ -1,5 +1,5 @@
 # From: https://www.kernel.org/pub/software/scm/git/sha256sums.asc
-sha256  f689162364c10de79ef89aa8dbf48731eb057e34edbbd20aca510ce0154681a3  git-2.54.0.tar.xz
+sha256  ca988eb9af7d8770339df7cdc38106fec8244664ff886840767cb9be3ef0e16c  git-2.54.1.tar.xz
 # Locally calculated
 sha256  5b2198d1645f767585e8a88ac0499b04472164c0d2da22e75ecf97ef443ab32e  COPYING
 sha256  1922f45d2c49e390032c9c0ba6d7cac904087f7cec51af30c2b2ad022ce0e76a  LGPL-2.1
diff --git a/package/git/git.mk b/package/git/git.mk
index 10ef081223..e027fd017e 100644
--- a/package/git/git.mk
+++ b/package/git/git.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GIT_VERSION = 2.54.0
+GIT_VERSION = 2.54.1
 GIT_SOURCE = git-$(GIT_VERSION).tar.xz
 GIT_SITE = $(BR2_KERNEL_MIRROR)/software/scm/git
 GIT_LICENSE = GPL-2.0, LGPL-2.1+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
