Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BB3606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p0ZyWvYA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Dc3+Hdgw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12EB8411DB;
	Sat, 19 Dec 2026 10:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JSDAoU_fg8WX; Sat, 19 Dec 2026 10:26:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AFF7140CCF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675987;
	b=Tv2ZX7wkxej+9fvSUpYtITK5V+bP+Fvg3qqO3cY3pe67yW9QuZwPmFRCbzMKLlf9kCBN
	 kPBFYFEvvRVwpOWQ4wDzFB4a67tffJgUG7wBEW6zw6/mIF9EhKz1WxKi8roO4WgiWj2hy
	 SmBSVGVl3W3j98hZZSrYG1aa0UR5U9v7FOvydPqxZF6klGXkHeQzm3DTLD4MT2bbytN2b
	 5VZAx9r2SrdQFqyTgi+KNCInl7Rs4lx2800tS2EyZDBV8M/ujkc0OxHLyTgJi8lmURJLS
	 n5L9htyb23Scl7SKRRof/Jf1XZScondMWZC1NnjNhW+OpkFdxRptLM+xKdTbSFi/lJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7bZmYLHOwkU4PKTeKNgWyLJY3FiWyRfSlLCXQRbrbKU=;
	b=Gc7h97XzVXG8WVU5JsfzD3YlPzhEjIaYh1UID3RMj/NSxXNDm/0TqHXe54ww91GFIrBE
	 glOcwiDyXK+PBectkS2bTsC2KfYLynrdBgs+xFcKI9IFTkIfRK9j7aCshxL59/UumEG+u
	 EbaWDLnMKrHvj2Ua5vcXBKryK5mHaYIvCK4APCMg0ybvjf6EBvD8vr/AM57KzReOd8a6n
	 lcc8osKyFy2uGOKH9DmPnvIscfsN+Xzt7xePnuTNx0rG9R4subXS7RizVVCN3oj6C4enN
	 djYrgYSuNmphgJdafNzY9p/HEzuN+YWDXi1BxwBA6uURzxnAIQI91tIqicrNNtEoXCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675987;
	bh=7bZmYLHOwkU4PKTeKNgWyLJY3FiWyRfSlLCXQRbrbKU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p0ZyWvYAoLmvZ5/pvimTQQ2zB+7r6TEyTjVcpEN1y6KebgLDx76MYMZNs34Bg3EsW
	 cNrXupsLTe2VlMisB1LSadqNJbSRrI8FmPFvBlmk65+ne/sBURYzv/M+05r6c6CW62
	 /H+IFTkYs2mDCMimiEthn9TLZRZqqygb4ma2ypL2H1tcvci0LNa0TH4ST8LYwrseV0
	 qE7PeZVE6k0grA1IfI+zHdnYHzmfaQ23+O/R0FlIX+8Er2890UgP33R8ZJDJHreY1b
	 T2EvBU6OmE1NujWLzZoXZg4GkdPHvIt4pnlcOwTVtRl7EgR9/zWZdhkewOrU1eVu2/
	 J13vxies7hNIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AFF7140CCF;
	Sat, 19 Dec 2026 10:26:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF2B31A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A07148207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGVDPZt0lQHG for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECA4181FF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Dc3+Hdgw
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ECA4181FF3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:24 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erduxsf4hW4WderduxMrvZ; Sat, 19 Dec 2026 11:26:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675982; bh=KytzAGyBSUILqnkGqg4nd+ZOF63nTjq8T9bmy2mTSa4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Dc3+HdgwPxv9wLeqZvtQ3Ee9QSqzgYQlaS+k8dqhCQrnaD+u/y7iwWQ0QlfF2YXK3
 CiSR/OIsgeZ3BTcod9ks4SKaJEcfUS44agXoJCSqAVh+4YXPat5ELA4xKf+wJ9GIDr
 xlkoxHy3MxBKkpV9jrbnuqztch+0XPVFG+yZYisOyLZwqSVDA4Zh2oj8ioJaop/GJR
 HMgiNyJ5XltBO0kTLoUTceTvBxbKoZTYczTVOCOIkkEPQlkhcvReFYUPW7JoHviZWb
 qp2jNJcBr4ljOPb0qkIRtQo/taewFyQ3IRCORoAVQIOiR3RpP/TQxmQ/enbMiN7OJr
 4An+soqQoQAgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:26:22 +0100
Message-ID: <20261219102622.365508-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260308182009.38009-1-chakrabortyshubham66@gmail.com>
References: <20260308182009.38009-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCkWzgxFXtU3PmulBKtKg+UGeEG82zsFxZfTgACMVkXLi8fU9tcwnyPDNDLY6+TP0U20QbJuVm01SDDTVgeXlm46XWZ6RVcuF2BSlgngYuK183JiODOU
 wlwliOMVoJ43yDoQXnKI5Mv8VfUsKzjvY32IExI1Bwpz9JUsT/2bdgKfD609HEjamxMG9+18a0u9O1TEq1tnOaS0M6AapZkhiv2zrhGhBu6E2q42bVlijWut
 jFIWkQ6XaNUOAM99YMLKA4+hCqv2Oo/v88Qz6N8jr7k=
Subject: Re: [Buildroot] [PATCH 1/2] package/ccrypt: fix getopt_long check
 for cross-compilation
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 08/03/2026, Shubham Chakraborty wrote:
> When cross-compiling, the AC_RUN_IFELSE check for getopt_long argument
> reordering in configure.ac fails and defaults to "no". This forces the
> build to use a stale bundled version of GNU getopt from the late 90s.
>
> This bundled code conflicts with modern C standards (C23/GCC 15):
[...]

in the meantime the build failure itself has been fixed by commit
8e9bda8e64 ("package/ccrypt: fix build with GCC 15 on musl"), which
fixes the bundled getopt prototypes, so on current master (7f6f6680ee)
ccrypt builds fine with bootlin-x86-64-musl (gcc 15.3) even without
this patch.

Your patch still applies and builds on top of it, and I confirm it
does what it says:

  before: checking whether to use included getopt... yes
          (getopt.o/getopt1.o built from the bundled copy)
  after:  system getopt_long used, bundled getopt not built

So it is not a build fix anymore but still a valid improvement, if you
want to go on with it please send a v2 with:

 - the commit log reworded accordingly: no failure is fixed anymore,
   mention 8e9bda8e64; the last two paragraphs are also indented by
   mistake

> Since all toolchains supported by Buildroot provide a working
> getopt_long, default to have_getopt_long=yes when cross-compiling.

 - what the configure test checks is that getopt_long() permutes
   argv; that's true for glibc, uClibc-ng and musl, please state it
   explicitly since that's the assumption the patch relies on

> +Upstream: Not submitted (bundled getopt is very old, probably better to fix in ccrypt)

 - this change is not Buildroot specific, please submit it upstream
   (https://sourceforge.net/p/ccrypt/patches/, like Yegor did for the
   other patch) and point Upstream: to it

> + create mode 100644 package/ccrypt/0001-fix-getopt-long-check-for-cross-compilation.patch

 - there is now already a 0001-Fix-build-with-C23-compilers-on-non-glibc-systems.patch,
   so this one must become 0002-...

> +CCRYPT_AUTORECONF = YES

 - please add a comment above it: "# 0002-... patches configure.ac"

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
