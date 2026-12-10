Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA2E606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r23o+siX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C7waQxEJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B78282049;
	Thu, 10 Dec 2026 16:12:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wf3z1WHVkBgn; Thu, 10 Dec 2026 16:12:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E5F68204B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919124;
	b=p00PRkhwxd98ELJLCMwDvT5V/uyLZoJkHrasZhpSqjj2vEf3DtDyxQvXjsiX4DXBgKVs
	 1GhVTqKGssRzqeqA0tq8PXftwtc87Kaxx3hfXdgxOkhXoNkjyemA7amKc+lNAqjZOUDmK
	 oMJwewtmzJX78/ur6dFlNBCe5zgbaFDGagd2h4+UaE8S22InYWWGXlE7sr7eaMbeea37g
	 R0b/xk6zbn7wK5Yl/WGj7wL5x+TEAjpuBZU3v9mB34XEtoEEWGaN3wuHsrk7r1kVbTWeI
	 Se5BsSDVTSDxwPoYeWEMvWAjctPr3pfZ4Kq28LKj/9ymm8sflW1gQRhpccOeneUOyWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919124;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eB/FeDeuOe1p9OpryoM1AUulxf3pgS10NLZbbmMU4Oc=;
	b=DBpEwKddobJfn2cuz77qimhcxbtVhJUEAaWCgZDa0naGQophFA/9RF10kZ1OfQGdKbNQ
	 mvwnL3f51atoTUhRJRZsHPuwRHab/Uc27op2fPgCsheYK+4MQXygpACqyduWjFVadBTcO
	 W+1ve80M5y/2Wm4EJ49NIDyyCe3S/mNnD/mbPZ21uJ5/1HauSMgX465xdq2sThBmDgssM
	 17QrESXwWqdY6KiCuf7Fz367eT5/9rq5bVxucju6wKJ6GrS9T/jpXgizYejC4sKAy4nyU
	 nd+I3AfKrSEU2t3tr7rHoY71DIUkP0diZbRMkVG9L2+7lsxo6Jk9vopCG8+in3hrejQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796919124;
	bh=eB/FeDeuOe1p9OpryoM1AUulxf3pgS10NLZbbmMU4Oc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r23o+siXAXtR1VcJxniGMh2gitT0IK3Xm2END6PhOUjfXGD9nm2vmqC5iOktVHt+M
	 xR6REMyasGrWrMtDxMVm96MumxzNFjtXS7H5S44Rb7+hzXIV6tAgofpPq4Db1pXye5
	 qsSIw5IlJitqg/W/eN7MfH20mZLg06OCAA12D9VV/A4AABvKYnUI02H7rWpOjKhBe1
	 NjUfw6/gPhjIZJ/INtCGPYzympdCXPFbZb6r9E0Kko1tHnV80wSaA9leeBtzA+w7Fh
	 L8JtoDf5WQh/sFwZLVh/ZD2YID58djv70baFpWy6HuBZMM+S9yzIo+QX60XVxb1Fe6
	 7hUhReTcmmNGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E5F68204B;
	Thu, 10 Dec 2026 16:12:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E1C2478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:12:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 741EE400C4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:12:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GSfUcKCN6oxI for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:12:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DF2B7400BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=C7waQxEJ
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DF2B7400BE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:11:59 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgkPxePcg6VShbgkPxY53z; Thu, 10 Dec 2026 17:11:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796919117; bh=cucLoZblKJ7YY1EFYgl4PTLTp5/JRuvO1MYSdCJzkCg=;
 h=From:To:Subject:Date:MIME-Version;
 b=C7waQxEJSqd7t7yoh81lrfKfzD/g6tlf8aGL5IeqOBc1bdZyVDFq0EgiqDxb1k7Cj
 sCdbuUt31CZYsxbVEtyfDAhDgNhEBSAkjoQlwCK0Fz06J05tQXO8UlZ/XaN4dnvg7v
 0G2J8zr+d2JQY7fUes2Tsh39Yuq65yOFMlRN5Y3OQfb61WXeI121MIyShn8x6mVsni
 TLfgArURnCrUn4I7OKhRwCuZsoOtq6gCPx4NK4vyuLGs6GQTrKN3EPGahSknlw4ZwA
 0haTwHTLL1jKWty8+3TsIuo6+RiZDTQ5dUtui7qA8Z+yEJ0s2wNwyC8xi1yAGQ1hKJ
 9bfjxM5yF/Gww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Francois Perrad <francois.perrad@gadz.org>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 17:11:57 +0100
Message-ID: <20261210161157.1508607-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260119142348.815064-1-francois.perrad@gadz.org>
References: <20260119142348.815064-1-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJRGEL0jJBLspBrjn6ELiQz76YXklFhStuybAv0c7GeQn145IYoBba9RbXac5hD3Hf+eu26/1LjJYGPvK/+4xPnyqr2Lv4aVXHaV0ErbgalosBFKPt22
 fmmnVv8vGpdtGAM0gIT5DXOGSsF/yACl5urKNxvbtfp6Yi0olNei0ESq/Kmmt0V6pLt4Z53syA1fbVV9b01vUlkLTaO1cLKyVGw+RpKcWm1Hskztctz+FA07
 Tk6pnE9lzrRAu6jv86+SMOz7iUX0gXCM9F/TERQaRW0=
Subject: Re: [Buildroot] [PATCH] package/lua-ev: fix cmake4 compatibility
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francois,

On 19/01/26, Francois Perrad wrote:
> +Subject: [PATCH] cmake4

Please give the embedded patch a descriptive subject and a short
description, e.g. "CMakeLists.txt: bump cmake_minimum_required to 3.10"
and why (CMake 4 removed compatibility with versions < 3.5).

> +Upstream: minimal part of https://github.com/brimworks/lua-ev/pull/31/files

PR #31 is still open and is a much larger change ("Update CMake to use
PkgConfig for Lua discovery"). Please make that clear, e.g.:

  Upstream: https://github.com/brimworks/lua-ev/pull/31 (partial backport, not merged yet)

> ++CMAKE_MINIMUM_REQUIRED (VERSION 3.10)
> + PROJECT(lua-ev C)
> +-CMAKE_MINIMUM_REQUIRED (VERSION 2.6)

The change itself looks good to me (and moving it before PROJECT() is
the right thing to do).

I've build-tested it on current master in the Buildroot CI docker image,
x86_64 glibc, with the system cmake hidden so Buildroot builds
host-cmake 4.4.4:

- master: fails with "Compatibility with CMake < 3.5 has been removed
  from CMake."
- with your patch: builds, /usr/lib/lua/5.4/ev.so is installed

So with the embedded patch description fixed:

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Also, the Upstream: tag is usually placed before the Signed-off-by:
line.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
