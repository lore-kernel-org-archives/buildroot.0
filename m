Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F9B606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kwfJbZAS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D35A40E9C;
	Fri,  4 Dec 2026 13:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XoNgUUXHPDry; Fri,  4 Dec 2026 13:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E9D040E7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389336;
	b=TKnnhS2HSSwVSloRIqrWPCQYc7dYc7lUb7CDuDpUzEvkLJGS7TlnbccE7kZB8b9fX0XJ
	 2R9GEK2Iuqg1aMfHYVmHSwgCMOJIGE0IxfI115moQMbW8YyijkKccPvIh14/eKon3FxIJ
	 yN2EDbeiSlptFrjjwq020JCmOlTZ1AveuFsPtlIVFnDAzmjKTV2JJzrbH7XEhSPLghs6u
	 XoCg1yXplELyxS/TcGCZag1+R6oJYUxIhvhwBUlrS79l15RwCJWjC5ok0+GBlSpH8RQhP
	 j/iy6RaRPS6H4ZP3ZQaLNjfiPW79xL7nN8ROuAIGHSAwYA/+BF8Zf2nOQwHCBjGRbiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IJrjCu6COIehj37liuxwp1O2TL3wQ+8QBCtxcxSEzn8=;
	b=rZ3mzE0HdBOGzs9wQJiUwTIg66GBNC36TM7ycZyq/NvY4axpi0s5C2otVrTC5m5Buo4X
	 7ZOKLO55xAqt2vnRAeQLXfQf0oq0W5AhFSAEcyIoGtc5PEp7ar/MfQxacgCBEeXdFqTjW
	 lZgVegKtJECy+Jj39RoePKPYfiyTTsiLoV9RHStRLB2sg/JQo/EYCoc0J5m2RlRNNhDur
	 dttbIjtfl1nWWmd4oNHkJRbmbqiltCDMRkwS9nvXyiSsRIb1ERasLdLqp3BJQfNHeZ9Xb
	 pnFXHbVqdiVCqObksjQUQHx6EKBoYUd2EgTzhK9mTUJjdZ5panjYM75ztaluzCXJwaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389336;
	bh=IJrjCu6COIehj37liuxwp1O2TL3wQ+8QBCtxcxSEzn8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kwfJbZAS+FFc7XvmgGO11dsJ99mXAKUbrcLTJgCbdGslO2CNUQFvfo79ffG9Z6C6O
	 XVHvylLydi7eMOP9TFt0zRh3edNhnJrYzWXah4+IBabIAbEsuJM85qfwZHAlIZYZDE
	 oIAMuelw0YVRiFsIP0l2VnJ4REkFGrOx2+n81BbnQLwwp/Qq8WL9RxjxAczRhVbN6n
	 woV2AcKL2bc3wzh4TCiYU1QDf7J8XhmT6RYjjdwRVDLWT9xsJFrMLWAOmqtg+ssvgN
	 eHFuqAxi1UfcCQlgfAAPhb4vU1MahuzzwuuSlI0ccCm5PmgGGjJ9ZSqoUtr/p0KZ8D
	 z3H9QUeZL8TCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E9D040E7C;
	Fri,  4 Dec 2026 13:02:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 54667E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4293C40E7E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B__I5asngUSC for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F224540E7C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F224540E7C
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:10 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso751384f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389329; x=1796994129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XvmMVrf503STmlLywTS4rcjbSwAOpeOvhTqxPKXX7hc=;
 b=t1RCTleRfU5OJOHiKlpaoQQWI3E3s/TK/rUaJE6yUcGXBT9uOtVy4kDSRHnMn0VsWX
 eBUHIjqna4rwvToPfQWgJCoTExV70OuNil2wSL4jJF9iHRClts0CG3y6qnMD44tCP36o
 Piyh7uVQpjUQfMp4jUS+lv0aqbKJNPViCcBpdeyL+F0c/S/DdR8c9g61xF9546Aev/xY
 gEewJhVv1y4ZBCX4SUUOM6jLPpoAtFSvo8mpulAUEX2c6n3HYnPRSW1L3RE/okdJc3If
 MVa6ArTVG2SdIHqwkuxM0fAIeCa0+pqWoLONx+lb0qRFckM1VoF+uyWkvRIUzzImAj/6
 YyOA==
X-Gm-Message-State: APuU4Z87r5TcI0Zu7MMkPWXD3WCVl0b3MKUQjM904KjVZ0oLx+ef69u5
 hL2ICfykxISL2jJZ9ggGbstdtFFduZ8feko5DvVF3iebeZv33Q7yIEh4UYjGzbQsFzIQTS7ZJuY
 78J6KtDU=
X-Gm-Gg: AZFdTZeDF0A9O8DXelUu6V3cFINi4hrdknVsvDX9ZUBE6ZkR7w1fMIWCmJVit+oB+CJ
 /UrW4NG4R1bg2pulfZO4UjKiu7bmcxE8QRsZV4LsCj0dzF61Jnuiilob+qAKQcR2Zs83Ay9wnD2
 T8ZwELszA+qKL+lCJ3wcGRnewq+6KeYKHFY2Zhj6cUhuWIRsyspWhE15SvFnEbSr8skFWVOVT+/
 rXUX8g8O7SLsxFB0gGeKnLgf/C2Fff+M16ZTLOhKFnezNkcX9ESbbMLwU6AuRylATLtCTg2njAv
 AkzL09UTBDM1SggM9ox+7fPSu1zg4lfiHd2QFR4BxuMnAuC3K4uZddif7p+aci1+jotO8sZRs2A
 ssI7MgcjNy5qL1/xSiDbVx61+uUSl1v+QtOcdQm7Mfhu+nWXfoh8kVa+Wataz3lpruJVFNdThVr
 E8i/BKy540x93DnGDo4hSOqXDFscymJRZrS/Q97n3EyHUfgSbkkiU2+6WuEsE3VwfVhVoRazUoB
 1ZS7Jmbz4/5KKpbbJMQKkONIb6qJbGNBgsuDFmyCgAB+nZCMsrIhQmG7+owdQ+YJs/j5nYZWtVH
 oWWUD6bdmNsrgrF20lUZRBqdymWU4+A=
X-Received: by 2002:a05:6000:2c13:b0:4aa:874c:a1c7 with SMTP id
 ffacd0b85a97d-4d1eb1255a7mr3777842f8f.43.1796389329008; 
 Fri, 04 Dec 2026 05:02:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17340187dsm5581662f8f.27.2026.12.04.05.02.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:08 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:05 +0100
Message-ID: <20261204130207.1525588-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261105132521.3787872-1-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/1] package/fakeroot: add patch to fix
 segfault with glibc 2.44
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Glibc 2.44 changed handling of FTS.fts_statp in a way that causes
> segfaults when using fts_read() with certain flags, please see patch
> description for details. This showed in a Buildroot build on Arch with
> BR2_TARGET_ROOTFS_CPIO_DRACUT=y: dracut-install uses fts_read() when
> searching kernel modules to install, and segfaulted.
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
> Changes v1 -> v2:
> * patch was accepted upstream, change Upstream: URL from MR to commit
>   on main
> 
> v1: https://patchwork.buildroot.org/project/buildroot/patch/20261016125527.1314651-1-fiona.klute@gmx.de/
> 
>  ...t-FTS.fts_statp-to-NULL-fix-segfault.patch | 113 ++++++++++++++++++
>  1 file changed, 113 insertions(+)
>  create mode 100644 package/fakeroot/0001-Do-not-set-FTS.fts_statp-to-NULL-fix-segfault.patch
> 
> diff --git a/package/fakeroot/0001-Do-not-set-FTS.fts_statp-to-NULL-fix-segfault.patch b/package/fakeroot/0001-Do-not-set-FTS.fts_statp-to-NULL-fix-segfault.patch
> new file mode 100644
> index 0000000000..3320897d1c
> --- /dev/null
> +++ b/package/fakeroot/0001-Do-not-set-FTS.fts_statp-to-NULL-fix-segfault.patch
> @@ -0,0 +1,113 @@
> +From 5b72148221405de22589011e9f56247468a2c51a Mon Sep 17 00:00:00 2001
> +From: Fiona Klute <fiona.klute@gmx.de>
> +Date: Thu, 15 Oct 2026 18:25:16 +0200
> +Subject: [PATCH] Do not set FTS.fts_statp to NULL, fix segfault
> +
> +Glibc always allocates fts_statp since commit
> +99303f387179332d64e5ee34a6b58e82a523bae5 ("io: Use gnulib fts
> +implementation (BZ 22944, BZ 20331)"), and expects it to be allocated,
> +including using fts_statp->st_size to indicate whether fts_read should
> +stat the entry (see fts_set_stat_required() in io/fts.c). The
> +structure is reused, and with that setting fts_statp to NULL causes a
> +segfault on a following call that tries to set a field in fts_statp.
> +
> +Instead of setting fts_statp to NULL and checking for that, check for
> +FTS_NOSTAT and fts_info values indicating that fts_statp is undefined,
> +and leave fts_statp alone if either is true.
> +
> +Program to reproduce the problem with glibc versions newer than the
> +commit mentioned above (pass at least one directory on the command
> +line, files do not trigger the segfault):
> +
> +int main(int argc, char **argv) {
> +	if (!argv[1]) {
> +		printf("no parameters!\n");
> +		exit(1);
> +	}
> +
> +	FTS *fts = fts_open(&(argv[1]), FTS_NOSTAT | FTS_PHYSICAL, NULL);
> +	if (!fts) {
> +		perror("fts_open() failed");
> +		exit(2);
> +	}
> +
> +	for (FTSENT *ftsent = fts_read(fts); ftsent != NULL; ftsent = fts_read(fts)) {
> +		printf("seen: %s\n", ftsent->fts_accpath);
> +	}
> +	if (errno != 0)
> +		perror("fts_read() failed");
> +
> +	if (fts_close(fts) < 0) {
> +		perror("fts_close() failed");
> +		exit(3);
> +	}
> +	return 0;
> +}
> +
> +Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> +Upstream: https://salsa.debian.org/clint/fakeroot/-/commit/322d274c0899c82167794142ad2cd3e1a6e5ef07
> +---
> +
> + libfakeroot.c         |  9 ++++-----
> + libfakeroot_inode64.c | 11 ++++-------
> + 2 files changed, 8 insertions(+), 12 deletions(-)
> +
> +diff --git a/libfakeroot.c b/libfakeroot.c
> +index 69e2f6f..4a00fb8 100644
> +--- a/libfakeroot.c
> ++++ b/libfakeroot.c
> +@@ -2151,10 +2151,8 @@ FTSENT *fts_read(FTS *ftsp) {
> +   }
> + #endif /* LIBFAKEROOT_DEBUGGING */
> +   r=next_fts_read(ftsp);
> +-  if (r && ((ftsp->fts_options & FTS_NOSTAT)
> +-            || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK))
> +-    r->fts_statp = NULL;  /* Otherwise fts_statp may be a random pointer */
> +-  if(r && r->fts_statp) {  /* Should we bother checking fts_info here? */
> ++  if (r && !(ftsp->fts_options & FTS_NOSTAT
> ++             || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK)) {
> +     SEND_GET_STAT(r->fts_statp, _STAT_VER);
> +   }
> + 
> +@@ -2173,7 +2171,8 @@ FTSENT *fts_children(FTS *ftsp, int options) {
> + #endif /* LIBFAKEROOT_DEBUGGING */
> +   first=next_fts_children(ftsp, options);
> +   for(r = first; r; r = r->fts_link) {
> +-    if(r && r->fts_statp) {  /* Should we bother checking fts_info here? */
> ++    if (r && !(ftsp->fts_options & FTS_NOSTAT
> ++               || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK)) {
> +       SEND_GET_STAT(r->fts_statp, _STAT_VER);
> +     }
> +   }
> +diff --git a/libfakeroot_inode64.c b/libfakeroot_inode64.c
> +index ba5802c..e5aecbd 100644
> +--- a/libfakeroot_inode64.c
> ++++ b/libfakeroot_inode64.c
> +@@ -112,12 +112,8 @@ FTSENT *fts_read$INODE64(FTS *ftsp) {
> +   }
> + #endif /* LIBFAKEROOT_DEBUGGING */
> +   r=next_fts_read$INODE64(ftsp);
> +-#ifdef __APPLE__
> +-  if (r && ((ftsp->fts_options & FTS_NOSTAT)
> +-            || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK))
> +-    r->fts_statp = NULL;  /* Otherwise fts_statp may be a random pointer */
> +-#endif
> +-  if(r && r->fts_statp) {  /* Should we bother checking fts_info here? */
> ++  if (r && !(ftsp->fts_options & FTS_NOSTAT
> ++             || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK)) {
> +     send_get_stat64((struct stat64 *)r->fts_statp);
> +   }
> + 
> +@@ -136,7 +132,8 @@ FTSENT *fts_children$INODE64(FTS *ftsp,
> + #endif /* LIBFAKEROOT_DEBUGGING */
> +   first=next_fts_children$INODE64(ftsp, options);
> +   for(r = first; r; r = r->fts_link) {
> +-    if(r->fts_statp) {  /* Should we bother checking fts_info here? */
> ++    if (!(ftsp->fts_options & FTS_NOSTAT
> ++          || r->fts_info == FTS_NS || r->fts_info == FTS_NSOK)) {
> +       send_get_stat64((struct stat64 *)r->fts_statp);
> +     }
> +   }
> +-- 
> +2.55.0
> +
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
