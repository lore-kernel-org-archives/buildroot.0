Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA8B606A324
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 19:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QQ79cr6P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66C078103B;
	Sun,  6 Dec 2026 19:00:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ygiL-OCEJBif; Sun,  6 Dec 2026 19:00:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9369781064
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583629;
	b=X7asLC6xHSlv6n8ALom0GUiWTwRm0ircXkAw//wrDL7AhG/gwjl7fDw+s/5O8JOy23yH
	 2ucLwiWAGeu7hfLMhuFSyBrRzg9AmogmZdQuUCzMg3KXhjHmI7sK1qdQjH4AbPcz11JHu
	 v2LwUb2RKbvPHYgkefGUd9cIRimTvqP1SsRf5whb2MRI4BAid70vOSJYkVocP7mp7RIhM
	 UyUHfwOeQOMKDx5dBeGlf4APDmVTss6bECtyWKrO1rBNtVrNTLzLS/zlVHyxDuxNI09iR
	 aG1htnD3BXAWkOYGY68s9CPM1SlWGt3Dzo+vyw8dRMdWGEze7JSuvu8f4QBYqpHoOsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tKy8RdQDDKbNQ47RQjpG66DgU5PeXLCkU9XtqRUnIUE=;
	b=QzAfgNTNXAMtu8qdz3mBUku4rX7S2wNe18N/Pm/zzsHQZsdO01QZ9oUlI5i3ZKZWt/hY
	 2pYis+8SwgKS4vJLD47dJw2rXm9XXA0tsYuiTBE12U9x+gHpQn9MfXEQPLTMbEj1PetGn
	 x0S/2l1Egi03S0wlYvN2uOZqYEizGKe7QHLBw8J7f3fcEAEioG/wRgLyys0rUBjcTEGt1
	 nWpFYXq0lEbqdCN+Yu90XT2YkZdIBfbLGDnxygMSDBjTSYCEVOLK8SbpEP3bM+euT7dfL
	 LJmAVoySO414y2lUcJkKt6j2suVqiv/XD/jkeprYmcp4Yfb9fGZ9A7FGdPN+nrypAwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583629;
	bh=tKy8RdQDDKbNQ47RQjpG66DgU5PeXLCkU9XtqRUnIUE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=QQ79cr6PCjYh82KwkDGvn0gn95cBmzpfhYPlDJhaObru9u1NKO1SqN1TMHhYvgWXM
	 8WyzsY4ZArE/fER6rolY6ulskpYKn9MN9tO61XfiYJ3tSSJqC9JxZTaMBBGi+7TWtB
	 ZQn3/nZxb5vq+A4cGVepMdIspmKFx9r7Edb9q35qlnIShhpaPzZyHVvqKEJhLCHtO/
	 FPnkwxdcSWKn5jpkJtXsACCLg2HYWwbTwN+8lnj3dORWwvaEdf44wAeirsc4HQqKf5
	 NK67Oh3Asxkh5Q5u0ossM8WLUPpqzyIQ6IUWTWA835BcKGRj1iCEPMd332MNTtbBaa
	 wviNFiBwA71cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9369781064;
	Sun,  6 Dec 2026 19:00:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12A4AE0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:00:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 04AAC405DD
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:00:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ahs2xHgC6K6X for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 19:00:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B5293405C8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B5293405C8
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 19:00:25 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583624; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:TfkOXiDzByEhFLDD0Ok796bPNZoe
 YHTsiPNuk49I+ly5R4CazqFtGBUcYOnhGuDZJ6rsq73t3/7SBLw7ubEqsdbkQjlYIubZ3n94/+Z
 mmlMka5MEJ+KGlS256dsQjZlG2QugG3Hx5A71S5hxFy4yuljixHT+BmKDF1BUDICGAm+Z2ho/Cg
 afT7mp+O1HMQLvWcLbpyv6lhn3GAB6u1mQYtWytC+AT2qvzND1UooNM4rbRP6T5m4S9A9m8n3O5
 IQTK1zzuYuFLAfXbMNRUG01nRifZUx+xFzKZ+6LnI2iI1e+hLj9mEiNWSgUM4A+pC4Eqw68sj3Q
 1ot85Ln2//FPng==;
Message-Instance: m=1; h=sha256: YwS35HnSWkBfDPerShD7pL2iGLBa91fFETQ+yl1W/AI=:
 CUAWv6mPVVBquMb7z9syV3PJmZ0Y0v+8ZuAOjSJm/q4=, sha512:
 eWlMoMNsllZNXVIK5Z+3BaUwsceOmBzrJK0Lzt9UNqKSwxoyiPlER/bYIKI3E1xokwEXMtKlAuDnQuiYQLdbrg==:
 v01x9+YSYhxr/TeIgLgKCFQsgPJVV5HjgKUBwIgK9491uqL4mPAakzueTxhrplqzHHHHCeGZDYe5V8hzZ3VeXQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N49lJ-1yZV0Y473h-014VIB; Sun, 06
 Dec 2026 20:00:24 +0100
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 20:00:22 +0100
Message-ID: <20261206190022.372767-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:DlU3F/LI7l64pde7UsMZ5EVVbFxEzqnCFrBOwV+f4wPm9JVmZop
 CudstA0BttHkANSoZcfPnDhFr7Nd34a9YafaqjOX2+oLarCvJnsGhGEZ1VeuLvYmpep7wAH
 OabMRaRbziolGARAWY1Bqh0BkzlUqu43aG2Q7A2T0uG48ztwaGD3IimwP3MoPpgu+7V26Sk
 4O7hKytWfRa6Cl5obS0/w==
UI-OutboundReport: notjunk:1;M01:P0:si33jWHed2M=;DgOhVNkpcuGuLesaqhP1qcq79Hy
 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
 mj+e/HYb6Ng8ER6CTwjB9prH
Subject: [Buildroot] [PATCH v1] package/libffi: bump version to 3.8.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 3.8.3 (for details see [1], [2], [3])

[1] https://github.com/libffi/libffi/releases/tag/v3.8.1
[2] https://github.com/libffi/libffi/releases/tag/v3.8.2
[3] https://github.com/libffi/libffi/releases/tag/v3.8.3

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/libffi/libffi.hash | 4 ++--
 package/libffi/libffi.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index 2a98652d2d..3f9b215d8b 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
-# From https://github.com/libffi/libffi/releases/tag/v3.8.0
-sha256  7da3e2d9a171eb0a038f592ecad3ff2bb2550f3496d87b3b29ad0cf4430c0db4  libffi-3.8.0.tar.gz
+# From https://github.com/libffi/libffi/releases/tag/v3.8.3
+sha256  ec4eced49619165c5a18a66b00a0a501250e74eb1b0e7b6547c8beabf95a98e2  libffi-3.8.3.tar.gz
 # License files, locally calculated
 sha256  17b64dc60f3b6897a60f971e288b973f655c2edcdf08b25f3c3dd5549857881c  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index e022304193..05bb2b7aca 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.8.0
+LIBFFI_VERSION = 3.8.3
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
